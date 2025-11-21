#!/bin/bash

echo "🔍 Ejecutando diagnóstico..."

# Configurar PATH
export PATH="$PATH:/e/Program Files/Go/bin"

cd /e/Proyectos/DigSigna/platform-templates/templates/template-go-gin

echo "1. Verificando Go:"
go version
echo "GOROOT: $(go env GOROOT)"
echo "GOPATH: $(go env GOPATH)"

echo ""
echo "2. Verificando estructura de paquetes:"
find . -name "*.go" -path "*/internal/*" -o -name "*.go" -path "*/pkg/*" | head -10

echo ""
echo "3. Ejecutando tests básicos:"
go test -v ./tests/ -run TestHealthEndpoint

echo ""
echo "4. Verificando cobertura:"
go test -cover ./...