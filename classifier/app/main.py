import logging
import os
from contextlib import asynccontextmanager

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from dotenv import load_dotenv

from app.routes import predict, recommend, model
from app.services import classifier_service, recommender_service

load_dotenv()

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(name)s: %(message)s",
)
logger = logging.getLogger(__name__)


@asynccontextmanager
async def lifespan(app: FastAPI):
    logger.info("VelvetPulse classifier starting up")
    try:
        if not classifier_service.is_model_cached():
            logger.info("No cached classifier found – training now")
            classifier_service.train()
        else:
            logger.info("Cached classifier found – loading")

        if not recommender_service.is_model_cached():
            logger.info("No cached recommender found – training now")
            recommender_service.train()
        else:
            logger.info("Cached recommender found – loading")
    except Exception:
        logger.warning("Model initialisation failed – service will use fallbacks", exc_info=True)

    yield

    from app.db import close_pool
    close_pool()
    logger.info("VelvetPulse classifier shut down")


app = FastAPI(
    title="VelvetPulse Classifier",
    description="ML microservice for purchase-tier classification and product recommendations",
    version="1.0.0",
    lifespan=lifespan,
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(predict.router)
app.include_router(recommend.router)
app.include_router(model.router)


@app.get("/health")
async def health():
    return {
        "status": "ok",
        "service": "velvetpulse-classifier",
        "classifier_cached": classifier_service.is_model_cached(),
        "recommender_cached": recommender_service.is_model_cached(),
    }


if __name__ == "__main__":
    import uvicorn

    port = int(os.getenv("PORT", "8000"))
    uvicorn.run("app.main:app", host="0.0.0.0", port=port, reload=True)
