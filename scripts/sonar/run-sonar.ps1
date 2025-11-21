param(
    [string]$Project = "templates/template-base",
    [string]$SonarEnvFile = "sonar.env"
)

# Cambiar al directorio raíz del proyecto Maven
$rootDir = Split-Path -Parent $PSScriptRoot
Set-Location $rootDir
Write-Host "Working directory: $(Get-Location)" -ForegroundColor Yellow

# Cargar variables desde archivo
if (Test-Path $SonarEnvFile) {
    Get-Content $SonarEnvFile | ForEach-Object {
        if ($_ -match "^(.*?)=(.*)$") {
            $name = $matches[1].Trim()
            $value = $matches[2].Trim()
            [Environment]::SetEnvironmentVariable($name, $value, "Process")
            Write-Host "Loaded: $name" -ForegroundColor Cyan
        }
    }
} else {
    Write-Warning "Archivo $SonarEnvFile no encontrado en $rootDir"
}

# Verificar variables requeridas
if (-not $env:SONAR_HOST_URL) {
    Write-Error "SONAR_HOST_URL no está definido"
    exit 1
}

if (-not $env:SONAR_TOKEN) {
    Write-Error "SONAR_TOKEN no está definido" 
    exit 1
}

Write-Host "Ejecutando análisis SonarQube en: $Project" -ForegroundColor Green
Write-Host "Sonar URL: $env:SONAR_HOST_URL" -ForegroundColor Cyan

# SOLUCIÓN: Ejecutar Sonar de manera diferente para proyectos multi-módulo
Write-Host "Ejecutando clean y verify primero..." -ForegroundColor Yellow
mvn clean verify -pl $Project

if ($LASTEXITCODE -ne 0) {
    Write-Error "Falló clean verify. No se puede continuar con Sonar."
    exit $LASTEXITCODE
}

Write-Host "Ejecutando análisis SonarQube..." -ForegroundColor Yellow

# OPCIÓN 1: Usar el comando corregido para multi-módulo
$projectName = $Project.Split('/')[-1]
mvn sonar:sonar `
    -Dsonar.projectKey=$projectName `
    -Dsonar.projectName="$projectName" `
    -Dsonar.host.url=$env:SONAR_HOST_URL `
    -Dsonar.token=$env:SONAR_TOKEN `
    -pl $Project

# Si falla la opción 1, intentar OPCIÓN 2
if ($LASTEXITCODE -ne 0) {
    Write-Host "Intentando método alternativo..." -ForegroundColor Yellow
    # OPCIÓN 2: Ejecutar desde el directorio del módulo
    Set-Location $Project
    mvn sonar:sonar `
        -Dsonar.projectKey=$projectName `
        -Dsonar.projectName="$projectName" `
        -Dsonar.host.url=$env:SONAR_HOST_URL `
        -Dsonar.token=$env:SONAR_TOKEN
    Set-Location $rootDir
}

if ($LASTEXITCODE -eq 0) {
    Write-Host " Análisis completado exitosamente!" -ForegroundColor Green
    Write-Host " Revisa los resultados en: $env:SONAR_HOST_URL" -ForegroundColor Cyan
} else {
    Write-Host " El análisis falló con código: $LASTEXITCODE" -ForegroundColor Red
}