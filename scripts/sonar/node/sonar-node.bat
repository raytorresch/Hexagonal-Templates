@echo off
setlocal enabledelayedexpansion

echo [INFO] Analisis SonarQube para Template Node Express...

REM Cambiar al directorio raíz del proyecto
cd /d "E:\Proyectos\DigSigna\platform-templates"

REM Verificar sonar.env
if not exist sonar.env (
    echo [ERROR] No se encuentra sonar.env
    pause
    exit /b 1
)

REM Leer variables específicas para Node Express
set SONAR_TOKEN_NODE_EXPRESS=
set SONAR_PROJECT_KEY_NODE_EXPRESS=
set SONAR_PROJECT_NAME_NODE_EXPRESS=
set SONAR_HOST_URL=

for /f "usebackq delims=" %%i in ("sonar.env") do (
    for /f "tokens=1,2 delims==" %%a in ("%%i") do (
        if "%%a"=="SONAR_TOKEN_NODE_EXPRESS" set SONAR_TOKEN_NODE_EXPRESS=%%b
        if "%%a"=="SONAR_PROJECT_KEY_NODE_EXPRESS" set SONAR_PROJECT_KEY_NODE_EXPRESS=%%b
        if "%%a"=="SONAR_PROJECT_NAME_NODE_EXPRESS" set SONAR_PROJECT_NAME_NODE_EXPRESS=%%b
        if "%%a"=="SONAR_HOST_URL" set SONAR_HOST_URL=%%b
    )
)

REM Verificar variables
if "!SONAR_TOKEN_NODE_EXPRESS!"=="" (
    echo [ERROR] SONAR_TOKEN_NODE_EXPRESS no definido
    pause
    exit /b 1
)

echo [INFO] Configuración cargada:
echo [INFO] - Project Key: !SONAR_PROJECT_KEY_NODE_EXPRESS!
echo [INFO] - Project Name: !SONAR_PROJECT_NAME_NODE_EXPRESS!
echo [INFO] - Host URL: !SONAR_HOST_URL!

REM Cambiar al directorio del proyecto Node.js
cd /d "E:\Proyectos\DigSigna\platform-templates\templates\template-node-express"

@REM echo [INFO] Verificando Node.js y pnpm...
@REM node --version
@REM pnpm --version

@REM echo [INFO] Instalando/verificando sonar-scanner localmente...
@REM pnpm add -D sonarqube-scanner

@REM echo [INFO] Ejecutando análisis SonarQube...
@REM echo [INFO] Esto puede tomar unos segundos...

REM Usar el sonar-scanner local directamente desde node_modules
".\node_modules\.bin\sonar-scanner" ^
  -Dsonar.projectKey="!SONAR_PROJECT_KEY_NODE_EXPRESS!" ^
  -Dsonar.projectName="!SONAR_PROJECT_NAME_NODE_EXPRESS!" ^
  -Dsonar.host.url=!SONAR_HOST_URL! ^
  -Dsonar.token=!SONAR_TOKEN_NODE_EXPRESS! ^
  -Dsonar.sources=src ^
  -Dsonar.sourceEncoding=UTF-8

if errorlevel 1 (
    echo [ERROR] Falló el análisis de SonarQube
    echo [INFO] Código de error: %errorlevel%
    pause
    exit /b 1
)

echo [INFO] Análisis de SonarQube completado exitosamente!
echo [INFO] Revisa los resultados en: !SONAR_HOST_URL!
pause