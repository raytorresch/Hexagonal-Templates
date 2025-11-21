# Python FastAPI Hexagonal Template

Template de microservicio en Python con FastAPI y arquitectura hexagonal.

## Características Específicas

- **Python**: 3.9+
- **Framework**: FastAPI
- **Arquitectura**: Hexagonal
- **ASGI**: Uvicorn

##  Estructura
[STRUCTURE.md](./STRUCTURE.md) para más detalles.

### Comenzando
```bash
pip install -r .\requirements\base.txt

docker-compose -f docker-compose.yml up

uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload

curl http://localhost:8000/api/v1/health
```

## Docker
```bash
# Construir imagen
docker build -t {{SERVICE_NAME}} .

# Verificar health checks
curl http://localhost:8000/api/v1/health
```

## Quality Gate
```bash
# Ejecutar SonarQube
bash scripts/sonar-analysis.sh
```
