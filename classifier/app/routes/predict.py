import logging

from fastapi import APIRouter, HTTPException

from app.services import classifier_service
from app.db import fetch_all

logger = logging.getLogger(__name__)
router = APIRouter(prefix="/predict", tags=["predict"])


@router.get("/user/{user_id}")
async def predict_user(user_id: str):
    """Return purchase-probability prediction for a single user."""
    result = classifier_service.predict(user_id)
    return result


@router.get("/campaign/{campaign_id}/summary")
async def campaign_summary(campaign_id: str):
    """Aggregate predictions for all respondents of a campaign."""
    respondent_rows = fetch_all("""
        SELECT DISTINCT a.user_id::text AS user_id
        FROM answers a
        WHERE a.campaign_id = %s
    """, (campaign_id,))

    if not respondent_rows:
        raise HTTPException(status_code=404, detail="No respondents found for this campaign")

    tier_distribution: dict[str, int] = {"low": 0, "medium": 0, "high": 0, "premium": 0}
    total_spend = 0.0
    count = 0

    for row in respondent_rows:
        pred = classifier_service.predict(row["user_id"])
        tier = pred.get("spend_tier", "medium")
        tier_distribution[tier] = tier_distribution.get(tier, 0) + 1
        total_spend += pred.get("predicted_monthly_spend", 0)
        count += 1

    return {
        "campaign_id": campaign_id,
        "tier_distribution": tier_distribution,
        "avg_predicted_spend": round(total_spend / max(count, 1), 2),
        "total_respondents": count,
    }
