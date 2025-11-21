from fastapi import APIRouter, Depends
from redis import Redis
import psycopg2
from app.core.config import get_settings
from app.core.logger import get_logger

router = APIRouter()
logger = get_logger("health-service")  # Se sobreescribirá por microservicio

def check_database():
    """Verifica conexión a base de datos"""
    settings = get_settings()
    try:
        conn = psycopg2.connect(
            host=settings.DB_HOST,
            port=settings.DB_PORT,
            database=settings.DB_NAME,
            user=settings.DB_USER,
            password=settings.DB_PASSWORD
        )
        conn.close()
        return True
    except Exception:
        return False

def check_redis():
    """Verifica conexión a Redis"""
    settings = get_settings()
    try:
        redis_client = Redis(
            host=settings.REDIS_HOST,
            port=settings.REDIS_PORT,
            password=settings.REDIS_PASSWORD or None,
            db=settings.REDIS_DB,
            socket_connect_timeout=1
        )
        return redis_client.ping()
    except Exception:
        return False

@router.get("/health")
async def health_check():
    logger.info(
        "Health check executed",
        action="health_check",
        endpoint="/health"
    )
    
    health_status = {
        "status": "healthy",
        "version": get_settings().VERSION,
        "dependencies": {
            "database": check_database(),
            "redis": check_redis()
        }
    }
    
    # Si alguna dependencia crítica falla, retornar error 503
    if not all(health_status["dependencies"].values()):
        health_status["status"] = "degraded"
    
    return health_status