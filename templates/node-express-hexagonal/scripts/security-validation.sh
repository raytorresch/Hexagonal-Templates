#!/bin/bash

echo " [SECURITY] Validando aspectos de seguridad..."

# 1. Verificar que no se ejecuta como root
if [ "$(whoami)" == "root" ]; then
    echo "❌ ERROR: Container no debe ejecutarse como root"
    exit 1
fi

# 2. Verificar permisos de archivos
check_file_permissions() {
    local file=$1
    local permissions=$(stat -c %a "$file")
    
    if [ "$permissions" -gt "644" ]; then
        echo "⚠️  WARN: Permisos inseguros en $file: $permissions"
        return 1
    fi
    return 0
}

# 3. Verificar variables de entorno sensibles
check_env_vars() {
    sensitive_vars=("REDIS_PASSWORD" "JWT_SECRET" "API_KEY")
    for var in "${sensitive_vars[@]}"; do
        if printenv | grep -q "^$var="; then
            if [ "${!var}" == "default" ] || [ -z "${!var}" ]; then
                echo "❌ ERROR: Variable sensible $var no configurada correctamente"
                return 1
            fi
        fi
    done
}

# 4. Validar que health check no expone información sensible
validate_health_endpoint() {
    local response=$(curl -s http://localhost:3000/health)
    
    if echo "$response" | grep -q "password\|secret\|key"; then
        echo "❌ ERROR: Health endpoint expone información sensible"
        return 1
    fi
    
    echo "✅ Health endpoint seguro"
    return 0
}