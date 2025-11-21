#!/bin/bash
set -e

echo "=== Generador de Servicios ==="

# Configuración de rutas
TEMPLATES_DIR="./templates"
SCRIPTS_DIR="./scripts"

# Validar que estamos en el directorio correcto
if [ ! -d "$TEMPLATES_DIR" ]; then
    echo "Error: No se encuentra directorio 'templates'. Ejecuta desde la raíz del proyecto."
    exit 1
fi

usage() {
    echo "Usage: $0 <template-type> <service-name> <output-dir>"
    echo "Templates disponibles:"
    ls "$TEMPLATES_DIR"
    exit 1
}

# Validar parámetros
if [ $# -ne 3 ]; then
    usage
fi

TEMPLATE_TYPE=$1
SERVICE_NAME=$2
OUTPUT_DIR=$3

# Validar template
if [ ! -d "$TEMPLATES_DIR/$TEMPLATE_TYPE" ]; then
    echo " Error: Template '$TEMPLATE_TYPE' no encontrado"
    usage
fi

echo "Generando servicio '$SERVICE_NAME'..."
echo "   Template: $TEMPLATE_TYPE"
echo "   Destino: $OUTPUT_DIR"

# Limpiar y crear directorio destino
rm -rf "$OUTPUT_DIR"
mkdir -p "$OUTPUT_DIR"

# 1. Copiar SOLO el template específico
echo "Copiando template..."
cp -r "$TEMPLATES_DIR/$TEMPLATE_TYPE/"* "$OUTPUT_DIR/" 2>/dev/null || true

# 2. Copiar scripts de Docker específicos
echo "Copiando scripts Docker..."
mkdir -p "$OUTPUT_DIR/scripts/docker"
case $TEMPLATE_TYPE in
    "go-gin-hexagonal")
        cp "$SCRIPTS_DIR/docker/build-go-gin.ps1" "$OUTPUT_DIR/scripts/docker/" 2>/dev/null || echo "Script Docker no encontrado"
        ;;
    "node-express-hexagonal")
        cp "$SCRIPTS_DIR/docker/build-node-express.ps1" "$OUTPUT_DIR/scripts/docker/" 2>/dev/null || echo "Script Docker no encontrado"
        ;;
    "python-fastapi-hexagonal")
        cp "$SCRIPTS_DIR/docker/build-python.ps1" "$OUTPUT_DIR/scripts/docker/" 2>/dev/null || echo "Script Docker no encontrado"
        ;;
esac

# 3. Copiar scripts de Sonar específicos  
echo "Copiando scripts Sonar..."
mkdir -p "$OUTPUT_DIR/scripts/sonar"
case $TEMPLATE_TYPE in
    "go-gin-hexagonal")
        cp -r "$SCRIPTS_DIR/sonar/go/"* "$OUTPUT_DIR/scripts/sonar/" 2>/dev/null || echo "Scripts Sonar no encontrados"
        ;;
    "node-express-hexagonal")
        cp -r "$SCRIPTS_DIR/sonar/node/"* "$OUTPUT_DIR/scripts/sonar/" 2>/dev/null || echo "Scripts Sonar no encontrados"
        ;;
    "python-fastapi-hexagonal")
        cp -r "$SCRIPTS_DIR/sonar/python/"* "$OUTPUT_DIR/scripts/sonar/" 2>/dev/null || echo "Scripts Sonar no encontrados"
        ;;
esac

# 4. Reemplazar placeholders
echo "Configurando servicio..."
find "$OUTPUT_DIR" -type f -exec sed -i "s/{{SERVICE_NAME}}/$SERVICE_NAME/g" {} + 2>/dev/null || true

echo "Servicio '$SERVICE_NAME' generado exitosamente en: $OUTPUT_DIR"
echo ""
echo "Próximos pasos:"
echo "   cd $OUTPUT_DIR"
echo "   git init"
echo "   Consulta el README.md para instrucciones específicas"