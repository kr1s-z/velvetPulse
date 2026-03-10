import logging

from fastapi import APIRouter

from app.services import recommender_service

logger = logging.getLogger(__name__)
router = APIRouter(prefix="/recommend", tags=["recommend"])


@router.get("/{user_id}")
async def recommend_products(user_id: str, n: int = 10):
    """Return product recommendations for a user."""
    result = recommender_service.recommend(user_id, n=n)
    return result
