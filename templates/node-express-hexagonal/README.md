# Node.js Express Hexagonal Template

Template de microservicio en Node.js con Express y arquitectura hexagonal.

##  Características Específicas

- **Runtime**: Node.js 18+
- **Framework**: Express.js
- **Arquitectura**: Hexagonal
- **Testing**: Jest + Supertest
- **Validation**: Joi
- **Logging**: Winston
- **Documentación**: Swagger UI

##  Estructura
[STRUCTURE.md](./STRUCTURE.md) para más detalles.

## Comenzando

### Prerrequisitos

- Node.js 18+
- npm o pnpm
- Docker (opcional)

### Desarrollo

```bash
# Instalar dependencias
npm install

# Ejecutar en desarrollo
npm run dev

# Ejecutar tests
npm test

# Construir para producción
npm run build
```

## Docker
```bash
# Construir imagen
docker build -t {{SERVICE_NAME}} .
```

## Quality Gate
```bash
# Análisis SonarQube
./scripts/sonar/run-sonar.sh
```