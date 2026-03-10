import logging

from fastapi import APIRouter

from app.services import classifier_service, recommender_service

logger = logging.getLogger(__name__)
router = APIRouter(prefix="/model", tags=["model"])


@router.post("/retrain")
async def retrain():
    """Retrain all ML models from current database data."""
    clf_result = classifier_service.train()
    rec_result = recommender_service.train()

    return {
        "classifier": clf_result,
        "recommender": rec_result,
    }
