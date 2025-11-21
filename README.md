# Platform Templates - Microservices Generator

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)

Una herramienta profesional para generar microservicios con arquitectura hexagonal preconfigurada. Diseñada para acelerar el desarrollo de plataformas distribuidas.

## Características

- **Generación Rápida** - Crea microservicios listos para producción en segundos
- **Arquitectura Hexagonal** - Implementación consistente de clean architecture
- **Multi-Stack** - Soporte para Go, Node.js y Python
- **Docker Ready** - Configuración Docker y Docker Compose incluida
- **Quality Gate** - Scripts de SonarQube integrados
- **Production Ready** - Estructura optimizada para entornos productivos

## Templates Disponibles

| Template | Stack | Framework | Características |
|----------|-------|-----------|-----------------|
| `go-gin-hexagonal` | Go | Gin | High performance, concurrencia nativa |
| `node-express-hexagonal` | Node.js | Express | Ecosistema NPM, desarrollo rápido |
| `python-fastapi-hexagonal` | Python | FastAPI | Tipado estático, documentación automática |

## Comenzando

### Prerrequisitos

- Git
- Docker (opcional, para contenerización)
- Node.js (para proyectos Node.js)
- Go (para proyectos Go)
- Python (para proyectos Python)
- SonarQube (opcional, para análisis de calidad)

### Instalación

```bash
git clone https://github.com/raytorresch/platform-templates.git
cd platform-templates
```
## Uso Básico

### Linux/Mac

```bash
./create-service.sh <template> <nombre-servicio> <directorio-destino>
```

### Windows

```powershell
.\create-service.ps1 <template> <nombre-servicio> <directorio-destino>
```

### Ejemplos

```bash
# Generar servicio Go
./create-service.sh go-gin-hexagonal hsm-service ../services/hsm-service

# Generar servicio Node.js
./create-service.sh node-express-hexagonal identification-service ../services/identification-service

# Generar servicio Python
./create-service.sh python-fastapi-hexagonal certificate-service ../services/certificate-service
```

## Estructura del Proyecto
```text
platform-templates/
├── templates/              # Templates disponibles
├── scripts/               # Scripts de build y análisis
├── create-service.sh      # Generador (Linux/Mac)
└── create-service.ps1     # Generador (Windows)
```

## Arquitectura
Cada template implementa arquitectura hexagonal (ports & adapters):

```text
cmd/
└── server/           # Punto de entrada de la aplicación
internal/
├── core/            # Lógica de negocio (independiente del framework)
│   ├── domain/      # Entidades y objetos de valor
│   ├── ports/       # Interfaces (puertos)
│   └── services/    # Lógica de aplicación
├── handlers/        # Adaptadores HTTP (controladores)
└── infrastructure/  # Adaptadores de infraestructura
    ├── adapters/    # Implementaciones concretas
    └── repositories/# Acceso a datos
configs/            # Configuraciones de la aplicación
scripts/           # Scripts de build y análisis
Dockerfile         # Contenerización
docker-compose.yml # Orquestación de contenedores
```

## Contribución
Las contribuciones son bienvenidas. Por favor lee [CONTRIBUTING.md](CONTRIBUTING.md) para detalles sobre nuestro código de conducta y el proceso de envío de pull requests.