```text
.
├── src/
│ └── {{SERVICE_NAME}}/
│ ├── main.py # Punto de entrada
│ ├── core/ # Lógica de negocio
│ │ ├── domain/ # Entidades Pydantic
│ │ ├── ports/ # Interfaces (ABC)
│ │ └── services/ # Servicios de aplicación
│ ├── infrastructure/ # Adaptadores externos
│ │ ├── adapters/ # Implementaciones
│ │ ├── repositories/ # Acceso a datos
│ │ └── database/ # Configuración DB
│ ├── interfaces/ # Capa de presentación
│ │ ├── http/ # Routers y dependencias
│ │ │ ├── routes/ # Definición de endpoints
│ │ │ ├── middleware/ # Middlewares
│ │ │ └── dependencies.py
│ │ └── events/ # Event handlers
│ └── utils/ # Utilidades
├── tests/ # Tests
├── scripts/ # Scripts de construcción
├── Dockerfile # Contenerización
├── pyproject.toml # Dependencias y configuración
└── requirements.txt # Dependencias (alternativo)
```