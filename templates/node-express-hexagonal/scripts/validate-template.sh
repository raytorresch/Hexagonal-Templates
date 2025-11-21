#!/bin/bash

set -e  # Exit on any error

echo "🔧 [DEVOps] Iniciando validación del template Node.js + Express + Redis"

# Variables
IMAGE_NAME="identification-service"
CONTAINER_NAME="id-service-test"
NETWORK_NAME="test-network"

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Función de logging
log_info() { echo -e "${GREEN}✅ [INFO] $1${NC}"; }
log_warn() { echo -e "${YELLOW}⚠️ [WARN] $1${NC}"; }
log_error() { echo -e "${RED}❌ [ERROR] $1${NC}"; }

# Cleanup function
cleanup() {
    log_info "Limpiando recursos de prueba..."
    docker rm -f $CONTAINER_NAME 2>/dev/null || true
    docker network rm $NETWORK_NAME 2>/dev/null || true
}

trap cleanup EXIT

# 1. 🔨 Validar construcción de imagen
log_info "1. Validando construcción de Docker image..."
docker build -t $IMAGE_NAME:test .

if [ $? -eq 0 ]; then
    log_info "✅ Construcción de imagen exitosa"
else
    log_error "❌ Falló la construcción de la imagen"
    exit 1
fi

# 2. 🛡️ Análisis de seguridad de imagen
log_info "2. Ejecutando análisis de seguridad..."
docker scan $IMAGE_NAME:test --file=Dockerfile --exclude-base || log_warn "Scan opcional falló"

# 3. 🌐 Crear red de prueba
log_info "3. Configurando entorno de prueba..."
docker network create $NETWORK_NAME

# 4. 🐳 Validar health check en contenedor
log_info "4. Validando health checks..."

# Iniciar contenedor con health check
docker run -d \
    --name $CONTAINER_NAME \
    --network $NETWORK_NAME \
    -p 3000:3000 \
    -e REDIS_URL=redis://mock-redis:6379 \
    --health-cmd="node health-check.js" \
    --health-interval=10s \
    --health-timeout=5s \
    --health-retries=3 \
    $IMAGE_NAME:test

# Esperar inicialización
sleep 10

# 5. 🩺 Verificar estado de health check
log_info "5. Verificando estado del health check..."
HEALTH_STATUS=$(docker inspect --format='{{.State.Health.Status}}' $CONTAINER_NAME)

if [ "$HEALTH_STATUS" == "healthy" ]; then
    log_info "✅ Health check PASSED - Estado: $HEALTH_STATUS"
else
    log_error "❌ Health check FAILED - Estado: $HEALTH_STATUS"
    docker logs $CONTAINER_NAME
    exit 1
fi

# 6. 🔌 Validar endpoints HTTP
log_info "6. Validando endpoints HTTP..."

# Verificar que el contenedor responde
HTTP_RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:3000/health || echo "000")

if [ "$HTTP_RESPONSE" == "200" ]; then
    log_info "✅ Endpoint /health RESPONDE - HTTP $HTTP_RESPONSE"
else
    log_error "❌ Endpoint /health NO RESPONDE - HTTP $HTTP_RESPONSE"
    exit 1
fi

# 7. 📊 Validar métricas de salud
log_info "7. Validando métricas de salud..."
HEALTH_RESPONSE=$(curl -s http://localhost:3000/health | jq . 2>/dev/null || curl -s http://localhost:3000/health)

echo "📈 Respuesta de health: $HEALTH_RESPONSE"

# 8. 🧹 Limpieza exitosa
log_info "8. Limpiando recursos..."
cleanup

echo -e "${GREEN}"
echo "🎉 VALIDACIÓN EXITOSA - TEMPLATE LISTO PARA PRODUCCIÓN"
echo "📦 Image: $IMAGE_NAME:test"
echo "🩺 Health: PASSED"
echo "🔧 Build: SUCCESS"
echo -e "${NC}"

exit 0