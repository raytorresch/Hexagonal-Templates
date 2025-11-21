#!/bin/bash

echo " [QA] Validando criterios de calidad..."

# 1. Verificar que los tests pasan
run_tests() {
    echo " Ejecutando tests..."
    npm test
    
    if [ $? -ne 0 ]; then
        echo "❌ Tests fallaron"
        return 1
    fi
    
    echo "✅ Todos los tests pasaron"
    return 0
}

# 2. Verificar cobertura de código
check_coverage() {
    echo "📈 Verificando cobertura..."
    coverage=$(npm run test:coverage -- --coverageReporters=text-summary | grep "Lines" | awk '{print $2}' | sed 's/%//')
    
    if (( $(echo "$coverage < 80" | bc -l) )); then
        echo "❌ Cobertura insuficiente: $coverage% (mínimo 80%)"
        return 1
    fi
    
    echo "✅ Cobertura adecuada: $coverage%"
    return 0
}

# 3. Validar que health check responde en menos de 2 segundos
check_response_time() {
    local start_time=$(date +%s%N)
    curl -s http://localhost:3000/health > /dev/null
    local end_time=$(date +%s%N)
    
    local response_time=$(( (end_time - start_time) / 1000000 ))
    
    if [ $response_time -gt 2000 ]; then
        echo "❌ Health check muy lento: ${response_time}ms"
        return 1
    fi
    
    echo "✅ Health check rápido: ${response_time}ms"
    return 0
}