# Templates Disponibles

Este directorio contiene todos los templates de microservicios disponibles para generación.

## Selección del Template Correcto

### go-gin-hexagonal
**Recomendado para:**
- Servicios de alto rendimiento
- Procesamiento concurrente
- Integración con sistemas de bajo nivel
- Microservicios críticos para performance

**Casos de uso:**
- API Gateway
- HSM Service
- Servicios de auditoría

### node-express-hexagonal
**Recomendado para:**
- Desarrollo rápido
- Ecosistema NPM extenso
- Prototipado y MVPs
- Servicios I/O intensivos

**Casos de uso:**
- Servicios de identificación
- APIs REST simples
- Servicios de colas de mensajes

### python-fastapi-hexagonal
**Recomendado para:**
- Desarrollo data-intensive
- APIs con documentación automática
- Machine learning integration
- Scripting y automatización

**Casos de uso:**
- Servicios de certificados
- Procesamiento de datos
- APIs con validación compleja

## Flujo de Generación

1. **Selección**: Elegir template basado en requisitos
2. **Generación**: Usar script de creación
3. **Configuración**: Ajustar variables de entorno
4. **Desarrollo**: Implementar lógica de negocio
5. **Despliegue**: Usar scripts de Docker incluidos

## Comparativa de Stacks

| Aspecto | Go | Node.js | Python |
|---------|-----|---------|--------|
| Performance | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐ |
| Desarrollo Rápido | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| Concurrencia | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ |
| Ecosistema | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| Learning Curve | ⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |

## Personalización

Cada template puede ser personalizado modificando los archivos en su directorio. Los placeholders `{{SERVICE_NAME}}` son reemplazados automáticamente durante la generación.

## Estructura Común
Todos los templates comparten:

- ✅ Arquitectura hexagonal
- ✅ Dockerfile
- ✅ Configuración de SonarQube
- ✅ Health checks
- ✅ Logging estructurado
- ✅ Manejo de configuración