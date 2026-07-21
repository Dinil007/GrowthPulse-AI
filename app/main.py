# GrowthPulse-AI — Entry Point
from fastapi import FastAPI

from app.api.analytics import router as analytics_router

app = FastAPI(
    title="GrowthPulse AI",
    description="Enterprise Product & Marketing Analytics Platform",
    version="1.0.0"
)

app.include_router(analytics_router)


@app.get("/")
def root():
    return {
        "message": "Welcome to GrowthPulse AI API",
        "docs": "/docs"
    }


@app.get("/health")
def health():
    return {
        "status": "healthy"
    }