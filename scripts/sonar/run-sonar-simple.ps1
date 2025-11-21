param(
    [string]$Project = "template-base"
)

# Configuración
$rootDir = Split-Path -Parent $PSScriptRoot
$sonarEnvFile = "$rootDir/sonar.env"

Write-Host "=== SONARQUBE ANALYSIS ===" -ForegroundColor Cyan
Write-Host "Project: $Project" -ForegroundColor Yellow

# Cargar variables de entorno
if (Test-Path $sonarEnvFile) {
    Write-Host "Loading configuration from $sonarEnvFile" -ForegroundColor Green
    Get-Content $sonarEnvFile | ForEach-Object {
        if ($_ -match "^(.*?)=(.*)$") {
            $name = $matches[1].Trim()
            $value = $matches[2].Trim()
            [Environment]::SetEnvironmentVariable($name, $value, "Process")
            Write-Host "  Loaded: $name" -ForegroundColor Gray
        }
    }
} else {
    Write-Host "Warning: sonar.env file not found" -ForegroundColor Yellow
}

# Verificar variables requeridas
if (-not $env:SONAR_HOST_URL) {
    Write-Host "ERROR: SONAR_HOST_URL not defined" -ForegroundColor Red
    exit 1
}

if (-not $env:SONAR_TOKEN) {
    Write-Host "ERROR: SONAR_TOKEN not defined" -ForegroundColor Red
    exit 1
}

# Navegar al módulo
$projectPath = "$rootDir/templates/$Project"
if (-not (Test-Path $projectPath)) {
    Write-Host "ERROR: Project path not found: $projectPath" -ForegroundColor Red
    exit 1
}

Set-Location $projectPath
Write-Host "Working directory: $(Get-Location)" -ForegroundColor Green

# Ejecutar Maven
Write-Host "Step 1: Running clean verify..." -ForegroundColor Yellow
mvn clean verify

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Build failed" -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "Step 2: Running SonarQube analysis..." -ForegroundColor Yellow
mvn sonar:sonar -Dsonar.host.url=$env:SONAR_HOST_URL -Dsonar.token=$env:SONAR_TOKEN

# Manejar resultado
if ($LASTEXITCODE -eq 0) {
    Write-Host "SUCCESS: SonarQube analysis completed!" -ForegroundColor Green
    Write-Host "View results at: $env:SONAR_HOST_URL" -ForegroundColor Cyan
} else {
    Write-Host "WARNING: SonarQube analysis failed" -ForegroundColor Red
    Write-Host "Continuing with next sprint tasks..." -ForegroundColor Yellow
}

# Volver a raíz
Set-Location $rootDir