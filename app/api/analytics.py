from fastapi import APIRouter, HTTPException
from sqlalchemy import text

from app.database.connection import SessionLocal

router = APIRouter(prefix="/analytics", tags=["Analytics"])


@router.get("/growth")
def get_growth_metrics():
    db = SessionLocal()

    try:
        result = db.execute(
            text("""
                SELECT *
                FROM vw_growth_metrics
                ORDER BY website_id;
            """)
        )

        rows = result.mappings().all()

        return {
            "success": True,
            "count": len(rows),
            "data": rows
        }

    except Exception as e:
        raise HTTPException(
            status_code=500,
            detail=str(e)
        )

    finally:
        db.close()