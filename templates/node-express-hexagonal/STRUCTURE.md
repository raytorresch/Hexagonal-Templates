```text
.
├── src/
│ ├── core/ # Lógica de negocio
│ │ ├── domain/ # Entidades y value objects
│ │ ├── ports/ # Interfaces
│ │ └── services/ # Servicios de aplicación
│ ├── infrastructure/ # Adaptadores externos
│ │ ├── adapters/ # Implementaciones
│ │ ├── repositories/ # Acceso a datos
│ │ └── database/ # Configuración DB
│ ├── interfaces/ # Capa de presentación
│ │ ├── http/ # Controladores HTTP
│ │ │ ├── routes/ # Definición de rutas
│ │ │ ├── middleware/ # Middlewares
│ │ │ └── validation/ # Esquemas de validación
│ │ └── websockets/ # WebSocket handlers
│ └── utils/ # Utilidades
├── tests/ # Tests
├── scripts/ # Scripts de construcción
├── Dockerfile # Contenerización
├── package.json # Dependencias
└── jest.config.js # Configuración testing