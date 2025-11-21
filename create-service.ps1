param(
    [string]$TemplateType,
    [string]$ServiceName,
    [string]$OutputDir
)

$ScriptDir = $PSScriptRoot
$TemplatesDir = "$ScriptDir\templates"
$ScriptsDir = "$ScriptDir\scripts"

# Validar parámetros
if (-not $TemplateType -or -not $ServiceName -or -not $OutputDir) {
    Write-Host "Usage: .\create-service.ps1 <template-type> <service-name> <output-dir>"
    Write-Host "Available templates:"
    Get-ChildItem $TemplatesDir | ForEach-Object { Write-Host "  $($_.Name)" }
    exit 1
}

# Validar template
if (-not (Test-Path "$TemplatesDir\$TemplateType")) {
    Write-Host "Error: Template '$TemplateType' no encontrado" -ForegroundColor Red
    exit 1
}

Write-Host "Generando servicio '$ServiceName' con template $TemplateType... " -ForegroundColor Yellow

# Crear directorio destino
New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null

# Copiar template base
Copy-Item -Path "$TemplatesDir\$TemplateType\*" -Destination $OutputDir -Recurse -Force

# Copiar scripts de Docker
$DockerScriptsDir = "$OutputDir\scripts\docker\"
New-Item -ItemType Directory -Path $DockerScriptsDir -Force | Out-Null

switch ($TemplateType) {
    "go-gin-hexagonal" {
        Copy-Item -Path "$ScriptsDir\docker\build-go-gin.ps1" -Destination $DockerScriptsDir -ErrorAction SilentlyContinue
    }
    "node-express-hexagonal" {
        Copy-Item -Path "$ScriptsDir\docker\build-node-express.ps1" -Destination $DockerScriptsDir -ErrorAction SilentlyContinue
    }
    "python-fastapi-hexagonal" {
        Copy-Item -Path "$ScriptsDir\docker\build-python.ps1" -Destination $DockerScriptsDir -ErrorAction SilentlyContinue
    }
}

# Copiar scripts de Sonar
$SonarScriptsDir = "$OutputDir\scripts\sonar\"
New-Item -ItemType Directory -Path $SonarScriptsDir -Force | Out-Null

switch ($TemplateType) {
    "go-gin-hexagonal" {
        Copy-Item -Path "$ScriptsDir\sonar\go\*" -Destination $SonarScriptsDir -Recurse -ErrorAction SilentlyContinue
    }
    "node-express-hexagonal" {
        Copy-Item -Path "$ScriptsDir\sonar\node\*" -Destination $SonarScriptsDir -Recurse -ErrorAction SilentlyContinue
    }
    "python-fastapi-hexagonal" {
        Copy-Item -Path "$ScriptsDir\sonar\python\*" -Destination $SonarScriptsDir -Recurse -ErrorAction SilentlyContinue
    }
}

# Reemplazar placeholders
$files = Get-ChildItem -Path $OutputDir -Recurse -File

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    $newContent = $content -replace "{{SERVICE_NAME}}", $ServiceName
    if ($content -ne $newContent) {
        Set-Content -Path $file.FullName -Value $newContent
    }
}

Write-Host "Servicio '$ServiceName' generado en $OutputDir" -ForegroundColor Green