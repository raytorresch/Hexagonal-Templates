from fastapi import FastAPI
from app.core.config import get_settings
from app.interfaces.routes.health import router as health_router
from app.interfaces.middleware.logging import LoggingMiddleware
from app.interfaces.middleware.error_handling import ErrorHandlingMiddleware

settings = get_settings()

app = FastAPI(
    title=settings.PROJECT_NAME,
    version=settings.VERSION,
    docs_url="/docs",
    redoc_url="/redoc"
)

# Middlewares
app.add_middleware(LoggingMiddleware)
app.add_middleware(ErrorHandlingMiddleware)

# Routers
app.include_router(health_router, prefix=settings.API_V1_STR, tags=["health"])

@app.on_event("startup")
async def startup_event():
    # Inicializar conexiones aquí
    pass

@app.on_event("shutdown")
async def shutdown_event():
    # Cerrar conexiones aquí
    pass