.PHONY: help install build build-dev run test clean

# Configuration
IMAGE_NAME := template-node-express
CONTAINER_NAME := node-express-test

help:
	@echo "Comandos disponibles:"
	@echo "  make install    - Instalar dependencias con pnpm"
	@echo "  make build      - Construir imagen Docker de producción"
	@echo "  make build-dev  - Construir imagen Docker de desarrollo"
	@echo "  make run        - Ejecutar contenedor"
	@echo "  make test       - Probar health checks"
	@echo "  make clean      - Limpiar contenedores e imágenes"

install:
	@echo "📦 Instalando dependencias con pnpm..."
	pnpm install
	@echo "✅ Dependencias instaladas"

build:
	@echo "🐳 Construyendo imagen Docker de producción..."
	docker build -t $(IMAGE_NAME) .
	@echo "✅ Imagen de producción construida"

build-dev:
	@echo "🔧 Construyendo imagen Docker de desarrollo..."
	docker build -f Dockerfile.dev -t $(IMAGE_NAME)-dev .
	@echo "✅ Imagen de desarrollo construida"

run:
	@echo "🚀 Ejecutando contenedor..."
	docker run -d -p 3000:3000 --name $(CONTAINER_NAME) $(IMAGE_NAME)
	@echo "✅ Contenedor ejecutándose en http://localhost:3000"

test:
	@echo "🩺 Probando health checks..."
	@sleep 3
	@curl -s http://localhost:3000/health >/dev/null && echo "✅ Health check: OK" || echo "❌ Health check: FAILED"
	@curl -s http://localhost:3000/health/live >/dev/null && echo "✅ Liveness probe: OK" || echo "❌ Liveness probe: FAILED"
	@curl -s http://localhost:3000/health/ready >/dev/null && echo "✅ Readiness probe: OK" || echo "❌ Readiness probe: FAILED"

clean:
	@echo "🧹 Limpiando..."
	-docker stop $(CONTAINER_NAME) 2>/dev/null || true
	-docker rm $(CONTAINER_NAME) 2>/dev/null || true
	-docker rmi $(IMAGE_NAME) 2>/dev/null || true
	-docker rmi $(IMAGE_NAME)-dev 2>/dev/null || true
	@echo "✅ Limpieza completada"

logs:
	docker logs -f $(CONTAINER_NAME)

size:
	@echo "📊 Tamaño de imágenes Docker:"
	docker images $(IMAGE_NAME)* --format "table {{.Repository}}\t{{.Tag}}\t{{.Size}}"