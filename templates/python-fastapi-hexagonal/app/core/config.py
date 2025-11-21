from pydantic_settings import BaseSettings
from functools import lru_cache

class Settings(BaseSettings):
    PROJECT_NAME: str = "Digital Signature Microservice"
    VERSION: str = "1.0.0"
    API_V1_STR: str = "/api/v1"
    
    # Database
    DB_HOST: str = "localhost"
    DB_PORT: int = 5432
    DB_NAME: str = "app"
    DB_USER: str = "user"
    DB_PASSWORD: str = "password"
    
    # Redis
    REDIS_HOST: str = "localhost"
    REDIS_PORT: int = 6379
    REDIS_PASSWORD: str = ""
    REDIS_DB: int = 0
    
    # HSM (para certificate-service)
    HSM_LIBRARY_PATH: str = ""
    HSM_SLOT: int = 0
    HSM_PIN: str = ""
    
    # Configuración de Logging (futura integración con audit-service)
    LOG_LEVEL: str = "INFO"
    ENVIRONMENT: str = "development"

    # FUTURO: Configuración para audit-service
    # AUDIT_SERVICE_URL: str = "http://audit-service:8000"
    # AUDIT_SERVICE_TIMEOUT: int = 5
    
    class Config:
        case_sensitive = True
        env_file = ".env"

@lru_cache()
def get_settings():
    return Settings()