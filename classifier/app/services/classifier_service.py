import os
import logging
from pathlib import Path

import numpy as np
import pandas as pd
import joblib
from sklearn.tree import DecisionTreeClassifier
from sklearn.feature_extraction.text import HashingVectorizer
from dotenv import load_dotenv

from app.db import fetch_all

load_dotenv()

logger = logging.getLogger(__name__)

MODEL_DIR = Path(os.getenv("MODEL_DIR", "./models"))
MODEL_DIR.mkdir(parents=True, exist_ok=True)

CLASSIFIER_PATH = MODEL_DIR / "spend_classifier.joblib"
META_PATH = MODEL_DIR / "classifier_meta.joblib"

TIER_THRESHOLDS = {"low": 500, "medium": 1500, "high": 3000}
TIER_LABELS = ["low", "medium", "high", "premium"]
TIER_SPEND_MIDPOINTS = {"low": 250.0, "medium": 1000.0, "high": 2250.0, "premium": 4000.0}

ALL_CATEGORIES = ["bags", "footwear", "tops", "bottoms", "outerwear", "accessories"]

_model: DecisionTreeClassifier | None = None
_meta: dict | None = None


def _amount_to_tier(monthly_spend: float) -> str:
    if monthly_spend < TIER_THRESHOLDS["low"]:
        return "low"
    if monthly_spend < TIER_THRESHOLDS["medium"]:
        return "medium"
    if monthly_spend < TIER_THRESHOLDS["high"]:
        return "high"
    return "premium"


def _load_option_universe() -> list[str]:
    """Get all distinct question_option values to build a stable one-hot encoding."""
    rows = fetch_all(
        "SELECT DISTINCT value FROM question_options ORDER BY value"
    )
    return [r["value"] for r in rows] if rows else []


def _build_user_features(user_rows: pd.DataFrame, option_cols: list[str]) -> np.ndarray:
    """Convert per-user aggregated data into a feature matrix."""
    features = []
    for col in option_cols:
        features.append(user_rows[col].values if col in user_rows.columns else np.zeros(len(user_rows)))

    for cat in ALL_CATEGORIES:
        col = f"cat_{cat}"
        features.append(user_rows[col].values if col in user_rows.columns else np.zeros(len(user_rows)))

    for num_col in ["avg_order_amount", "order_count", "days_since_last_order", "order_frequency"]:
        features.append(user_rows[num_col].values if num_col in user_rows.columns else np.zeros(len(user_rows)))

    features.append(user_rows["text_hash"].values if "text_hash" in user_rows.columns else np.zeros(len(user_rows)))

    return np.column_stack(features).astype(np.float64)


def _fetch_training_data() -> tuple[pd.DataFrame, list[str]]:
    """Fetch and join all required data from DB into a per-user DataFrame."""
    option_cols = _load_option_universe()

    # Survey answer option counts per user (one-hot style)
    answer_rows = fetch_all("""
        SELECT a.user_id::text AS user_id, qo.value
        FROM answers a
        JOIN question_options qo ON qo.id = a.question_option_id
        WHERE a.question_option_id IS NOT NULL
    """)
    answer_df = pd.DataFrame(answer_rows) if answer_rows else pd.DataFrame(columns=["user_id", "value"])

    # Pivot to one-hot: each option value becomes a column with count
    if not answer_df.empty:
        answer_pivot = answer_df.groupby(["user_id", "value"]).size().unstack(fill_value=0)
        # Ensure all option columns exist
        for col in option_cols:
            if col not in answer_pivot.columns:
                answer_pivot[col] = 0
        answer_pivot = answer_pivot[option_cols].clip(upper=1).reset_index()
    else:
        answer_pivot = pd.DataFrame(columns=["user_id"] + option_cols)

    # Text answer hashing (simple: hash text length + word count as a scalar feature)
    text_rows = fetch_all("""
        SELECT a.user_id::text AS user_id,
               string_agg(COALESCE(a.text_value, ''), ' ') AS all_text
        FROM answers a
        WHERE a.text_value IS NOT NULL AND a.text_value != ''
        GROUP BY a.user_id
    """)
    text_df = pd.DataFrame(text_rows) if text_rows else pd.DataFrame(columns=["user_id", "all_text"])
    if not text_df.empty:
        hvec = HashingVectorizer(n_features=16, alternate_sign=False)
        hashed = hvec.transform(text_df["all_text"]).toarray()
        text_df["text_hash"] = hashed.sum(axis=1)
    else:
        text_df["text_hash"] = []

    # Order stats
    order_rows = fetch_all("""
        SELECT
            o.user_id::text AS user_id,
            AVG(o.total_amount)::float AS avg_order_amount,
            COUNT(DISTINCT o.id)::int AS order_count,
            EXTRACT(EPOCH FROM (NOW() - MAX(o.ordered_at))) / 86400.0 AS days_since_last_order,
            CASE
                WHEN EXTRACT(EPOCH FROM (MAX(o.ordered_at) - MIN(o.ordered_at))) > 0
                THEN COUNT(DISTINCT o.id)::float / (EXTRACT(EPOCH FROM (MAX(o.ordered_at) - MIN(o.ordered_at))) / 2592000.0)
                ELSE 1.0
            END AS order_frequency,
            SUM(o.total_amount)::float AS total_spend,
            EXTRACT(EPOCH FROM (NOW() - MIN(o.ordered_at))) / 2592000.0 AS months_active
        FROM orders o
        WHERE o.status IN ('completed', 'shipped')
        GROUP BY o.user_id
    """)
    order_df = pd.DataFrame(order_rows) if order_rows else pd.DataFrame(
        columns=["user_id", "avg_order_amount", "order_count", "days_since_last_order",
                 "order_frequency", "total_spend", "months_active"]
    )

    # Category purchase distribution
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

    # Merge everything on user_id
    merged = order_df[["user_id", "avg_order_amount", "order_count",
                        "days_since_last_order", "order_frequency",
                        "total_spend", "months_active"]].copy()

    if not answer_pivot.empty:
        merged = merged.merge(answer_pivot, on="user_id", how="left")
    if not cat_pivot.empty:
        merged = merged.merge(cat_pivot, on="user_id", how="left")
    if not text_df.empty:
        merged = merged.merge(text_df[["user_id", "text_hash"]], on="user_id", how="left")

    merged = merged.fillna(0)

    # Compute target
    merged["monthly_spend"] = np.where(
        merged["months_active"] > 0,
        merged["total_spend"] / merged["months_active"],
        merged["total_spend"],
    )
    merged["tier"] = merged["monthly_spend"].apply(_amount_to_tier)

    return merged, option_cols


def train() -> dict:
    """Train the spend-tier classifier from database data."""
    global _model, _meta

    df, option_cols = _fetch_training_data()
    if df.empty:
        logger.warning("No training data available")
        return {"status": "error", "message": "No training data"}

    feature_names = option_cols + [f"cat_{c}" for c in ALL_CATEGORIES] + [
        "avg_order_amount", "order_count", "days_since_last_order", "order_frequency", "text_hash"
    ]

    X = _build_user_features(df, option_cols)
    y = df["tier"].values

    clf = DecisionTreeClassifier(
        max_depth=8,
        min_samples_leaf=5,
        class_weight="balanced",
        random_state=42,
    )
    clf.fit(X, y)

    meta = {
        "feature_names": feature_names,
        "option_cols": option_cols,
        "classes": list(clf.classes_),
    }

    joblib.dump(clf, CLASSIFIER_PATH)
    joblib.dump(meta, META_PATH)

    _model = clf
    _meta = meta

    logger.info("Classifier trained on %d users, classes=%s", len(df), list(clf.classes_))
    return {
        "status": "ok",
        "samples": len(df),
        "classes": list(clf.classes_),
    }


def _ensure_loaded():
    global _model, _meta
    if _model is None:
        if CLASSIFIER_PATH.exists() and META_PATH.exists():
            _model = joblib.load(CLASSIFIER_PATH)
            _meta = joblib.load(META_PATH)
        else:
            train()


def _build_single_user_features(user_id: str, option_cols: list[str]) -> np.ndarray | None:
    """Build the feature vector for one user."""
    # Option answers
    answer_rows = fetch_all("""
        SELECT qo.value
        FROM answers a
        JOIN question_options qo ON qo.id = a.question_option_id
        WHERE a.user_id = %s AND a.question_option_id IS NOT NULL
    """, (user_id,))
    selected_options = {r["value"] for r in answer_rows} if answer_rows else set()

    # Text hash
    text_rows = fetch_all("""
        SELECT string_agg(COALESCE(text_value, ''), ' ') AS all_text
        FROM answers
        WHERE user_id = %s AND text_value IS NOT NULL AND text_value != ''
    """, (user_id,))
    text_hash = 0.0
    if text_rows and text_rows[0]["all_text"]:
        hvec = HashingVectorizer(n_features=16, alternate_sign=False)
        text_hash = float(hvec.transform([text_rows[0]["all_text"]]).toarray().sum())

    # Order stats
    order_row = fetch_all("""
        SELECT
            AVG(total_amount)::float AS avg_order_amount,
            COUNT(*)::int AS order_count,
            EXTRACT(EPOCH FROM (NOW() - MAX(ordered_at))) / 86400.0 AS days_since_last_order,
            CASE
                WHEN EXTRACT(EPOCH FROM (MAX(ordered_at) - MIN(ordered_at))) > 0
                THEN COUNT(*)::float / (EXTRACT(EPOCH FROM (MAX(ordered_at) - MIN(ordered_at))) / 2592000.0)
                ELSE 1.0
            END AS order_frequency
        FROM orders
        WHERE user_id = %s AND status IN ('completed', 'shipped')
    """, (user_id,))
    ostats = order_row[0] if order_row else {}

    # Category counts
    cat_rows = fetch_all("""
        SELECT p.category, COUNT(*) AS cnt
        FROM order_items oi
        JOIN orders o ON o.id = oi.order_id
        JOIN products p ON p.id = oi.product_id
        WHERE o.user_id = %s
        GROUP BY p.category
    """, (user_id,))
    cat_counts = {r["category"]: r["cnt"] for r in cat_rows} if cat_rows else {}

    # Assemble
    feat = []
    for opt in option_cols:
        feat.append(1.0 if opt in selected_options else 0.0)
    for cat in ALL_CATEGORIES:
        feat.append(float(cat_counts.get(cat, 0)))
    feat.append(float(ostats.get("avg_order_amount", 0) or 0))
    feat.append(float(ostats.get("order_count", 0) or 0))
    feat.append(float(ostats.get("days_since_last_order", 0) or 0))
    feat.append(float(ostats.get("order_frequency", 0) or 0))
    feat.append(text_hash)

    return np.array(feat, dtype=np.float64).reshape(1, -1)


def predict(user_id: str) -> dict:
    """Predict spend tier for a single user."""
    try:
        _ensure_loaded()
    except Exception:
        logger.warning("Model not available, returning fallback")
        return _fallback_prediction(user_id)

    if _model is None or _meta is None:
        return _fallback_prediction(user_id)

    try:
        X = _build_single_user_features(user_id, _meta["option_cols"])
    except Exception:
        logger.exception("Feature extraction failed for user %s", user_id)
        return _fallback_prediction(user_id)

    if X is None:
        return _fallback_prediction(user_id)

    proba = _model.predict_proba(X)[0]
    classes = list(_model.classes_)
    probabilities = {cls: round(float(p), 4) for cls, p in zip(classes, proba)}
    predicted_tier = classes[int(np.argmax(proba))]

    predicted_spend = sum(
        probabilities.get(t, 0) * TIER_SPEND_MIDPOINTS[t] for t in TIER_LABELS
    )

    return {
        "spend_tier": predicted_tier,
        "probabilities": probabilities,
        "predicted_monthly_spend": round(predicted_spend, 2),
        "features_used": _meta["feature_names"],
    }


def _fallback_prediction(user_id: str) -> dict:
    """Return a reasonable fallback when the model or DB is unavailable."""
    return {
        "spend_tier": "medium",
        "probabilities": {"low": 0.25, "medium": 0.35, "high": 0.25, "premium": 0.15},
        "predicted_monthly_spend": 1250.0,
        "features_used": [],
        "_fallback": True,
    }


def is_model_cached() -> bool:
    return CLASSIFIER_PATH.exists() and META_PATH.exists()
