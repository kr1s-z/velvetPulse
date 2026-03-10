import os
import logging
from pathlib import Path

import numpy as np
import pandas as pd
import joblib
from sklearn.neighbors import NearestNeighbors
from dotenv import load_dotenv

from app.db import fetch_all

load_dotenv()

logger = logging.getLogger(__name__)

MODEL_DIR = Path(os.getenv("MODEL_DIR", "./models"))
MODEL_DIR.mkdir(parents=True, exist_ok=True)

RECOMMENDER_PATH = MODEL_DIR / "recommender.joblib"
RECOMMENDER_META_PATH = MODEL_DIR / "recommender_meta.joblib"

ALL_CATEGORIES = ["bags", "footwear", "tops", "bottoms", "outerwear", "accessories"]

_model: NearestNeighbors | None = None
_meta: dict | None = None


def _load_option_universe() -> list[str]:
    rows = fetch_all("SELECT DISTINCT value FROM question_options ORDER BY value")
    return [r["value"] for r in rows] if rows else []


def _build_user_matrix() -> tuple[pd.DataFrame, np.ndarray, list[str], list[str]]:
    """Build the feature matrix for all users (category prefs + answer vector)."""
    option_cols = _load_option_universe()

    # Category purchase counts per user
    cat_rows = fetch_all("""
        SELECT o.user_id::text AS user_id, p.category, COUNT(*) AS cnt
        FROM order_items oi
        JOIN orders o ON o.id = oi.order_id
        JOIN products p ON p.id = oi.product_id
        GROUP BY o.user_id, p.category
    """)
    cat_df = pd.DataFrame(cat_rows) if cat_rows else pd.DataFrame(columns=["user_id", "category", "cnt"])

    if not cat_df.empty:
        cat_pivot = cat_df.pivot_table(index="user_id", columns="category", values="cnt", fill_value=0)
        cat_pivot = cat_pivot.add_prefix("cat_").reset_index()
    else:
        cat_pivot = pd.DataFrame(columns=["user_id"] + [f"cat_{c}" for c in ALL_CATEGORIES])

    # Answer one-hot per user
    answer_rows = fetch_all("""
        SELECT a.user_id::text AS user_id, qo.value
        FROM answers a
        JOIN question_options qo ON qo.id = a.question_option_id
        WHERE a.question_option_id IS NOT NULL
    """)
    answer_df = pd.DataFrame(answer_rows) if answer_rows else pd.DataFrame(columns=["user_id", "value"])

    if not answer_df.empty:
        answer_pivot = answer_df.groupby(["user_id", "value"]).size().unstack(fill_value=0)
        for col in option_cols:
            if col not in answer_pivot.columns:
                answer_pivot[col] = 0
        answer_pivot = answer_pivot[option_cols].clip(upper=1).reset_index()
    else:
        answer_pivot = pd.DataFrame(columns=["user_id"] + option_cols)

    # Merge
    if not cat_pivot.empty and not answer_pivot.empty:
        merged = cat_pivot.merge(answer_pivot, on="user_id", how="outer")
    elif not cat_pivot.empty:
        merged = cat_pivot
    elif not answer_pivot.empty:
        merged = answer_pivot
    else:
        return pd.DataFrame(), np.array([]), option_cols, []

    merged = merged.fillna(0)
    user_ids = merged["user_id"].tolist()
    feature_cols = [c for c in merged.columns if c != "user_id"]
    X = merged[feature_cols].values.astype(np.float64)

    return merged, X, option_cols, user_ids


def train() -> dict:
    """Train the NearestNeighbors model on all users."""
    global _model, _meta

    merged, X, option_cols, user_ids = _build_user_matrix()
    if X.size == 0:
        logger.warning("No data for recommender training")
        return {"status": "error", "message": "No training data"}

    n_neighbors = min(10, len(user_ids))
    nn = NearestNeighbors(n_neighbors=n_neighbors, metric="cosine", algorithm="brute")
    nn.fit(X)

    meta = {
        "option_cols": option_cols,
        "user_ids": user_ids,
        "feature_matrix": X,
    }

    joblib.dump(nn, RECOMMENDER_PATH)
    joblib.dump(meta, RECOMMENDER_META_PATH)

    _model = nn
    _meta = meta

    logger.info("Recommender trained on %d users", len(user_ids))
    return {"status": "ok", "users": len(user_ids)}


def _ensure_loaded():
    global _model, _meta
    if _model is None:
        if RECOMMENDER_PATH.exists() and RECOMMENDER_META_PATH.exists():
            _model = joblib.load(RECOMMENDER_PATH)
            _meta = joblib.load(RECOMMENDER_META_PATH)
        else:
            train()


def _build_single_user_vector(user_id: str, option_cols: list[str]) -> np.ndarray:
    """Build feature vector for a single user in the same space as training."""
    cat_rows = fetch_all("""
        SELECT p.category, COUNT(*) AS cnt
        FROM order_items oi
        JOIN orders o ON o.id = oi.order_id
        JOIN products p ON p.id = oi.product_id
        WHERE o.user_id = %s
        GROUP BY p.category
    """, (user_id,))
    cat_counts = {r["category"]: r["cnt"] for r in cat_rows} if cat_rows else {}

    answer_rows = fetch_all("""
        SELECT qo.value
        FROM answers a
        JOIN question_options qo ON qo.id = a.question_option_id
        WHERE a.user_id = %s AND a.question_option_id IS NOT NULL
    """, (user_id,))
    selected = {r["value"] for r in answer_rows} if answer_rows else set()

    feat = []
    for cat in ALL_CATEGORIES:
        col = f"cat_{cat}"
        feat.append(float(cat_counts.get(cat, 0)))
    for opt in option_cols:
        feat.append(1.0 if opt in selected else 0.0)

    return np.array(feat, dtype=np.float64).reshape(1, -1)


def recommend(user_id: str, n: int = 10) -> dict:
    """Recommend products for a user based on similar users' purchases."""
    try:
        _ensure_loaded()
    except Exception:
        logger.warning("Recommender model not available, returning fallback")
        return _fallback_recommendations()

    if _model is None or _meta is None:
        return _fallback_recommendations()

    option_cols = _meta["option_cols"]
    user_ids = _meta["user_ids"]

    try:
        vec = _build_single_user_vector(user_id, option_cols)
    except Exception:
        logger.exception("Feature extraction failed for recommender, user %s", user_id)
        return _fallback_recommendations()

    distances, indices = _model.kneighbors(vec, n_neighbors=min(10, len(user_ids)))
    neighbor_ids = [user_ids[i] for i in indices[0] if user_ids[i] != user_id]

    if not neighbor_ids:
        return _fallback_recommendations()

    # Products bought by the target user
    user_products = fetch_all("""
        SELECT DISTINCT oi.product_id::text AS pid
        FROM order_items oi
        JOIN orders o ON o.id = oi.order_id
        WHERE o.user_id = %s
    """, (user_id,))
    owned_pids = {r["pid"] for r in user_products} if user_products else set()

    # Products bought by neighbors but not by target user, ranked by popularity
    placeholders = ",".join(["%s"] * len(neighbor_ids))
    rec_rows = fetch_all(f"""
        SELECT p.id::text AS id, p.name, p.brand, p.category,
               p.price::float AS price, COUNT(*) AS popularity
        FROM order_items oi
        JOIN orders o ON o.id = oi.order_id
        JOIN products p ON p.id = oi.product_id
        WHERE o.user_id::text IN ({placeholders})
        GROUP BY p.id, p.name, p.brand, p.category, p.price
        ORDER BY popularity DESC
        LIMIT %s
    """, tuple(neighbor_ids) + (n + len(owned_pids),))

    recommendations = []
    for row in (rec_rows or []):
        if row["id"] in owned_pids:
            continue
        recommendations.append({
            "id": row["id"],
            "name": row["name"],
            "brand": row["brand"],
            "category": row["category"],
            "price": row["price"],
            "score": round(row["popularity"] / max(len(neighbor_ids), 1), 3),
        })
        if len(recommendations) >= n:
            break

    return {
        "recommendations": recommendations,
        "based_on": f"Purchase patterns of {len(neighbor_ids)} similar customers",
    }


def _fallback_recommendations() -> dict:
    """Return popular products as a fallback."""
    rows = fetch_all("""
        SELECT p.id::text AS id, p.name, p.brand, p.category,
               p.price::float AS price, COUNT(*) AS popularity
        FROM order_items oi
        JOIN products p ON p.id = oi.product_id
        GROUP BY p.id, p.name, p.brand, p.category, p.price
        ORDER BY popularity DESC
        LIMIT 10
    """)
    if not rows:
        return {
            "recommendations": [],
            "based_on": "No data available",
            "_fallback": True,
        }
    return {
        "recommendations": [
            {
                "id": r["id"],
                "name": r["name"],
                "brand": r["brand"],
                "category": r["category"],
                "price": r["price"],
                "score": round(r["popularity"] / 100.0, 3),
            }
            for r in rows
        ],
        "based_on": "Most popular products (fallback)",
        "_fallback": True,
    }


def is_model_cached() -> bool:
    return RECOMMENDER_PATH.exists() and RECOMMENDER_META_PATH.exists()
