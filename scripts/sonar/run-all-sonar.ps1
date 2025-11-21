# Script para analizar todos los templates todo? test
$rootDir = Split-Path -Parent $PSScriptRoot
Set-Location $rootDir

# Cargar configuración
. .\scripts\run-sonar.ps1 -Project "none" -SonarEnvFile "sonar.env"

$templates = @(
    "templates/template-base",
    "templates/template-spring-boot", 
    "templates/template-security"
    # Agregar más templates aquí
)

foreach ($template in $templates) {
    Write-Host "`n🔍 Analizando: $template" -ForegroundColor Magenta
    Write-Host "=" * 50 -ForegroundColor DarkGray
    
    mvn clean verify sonar:sonar -pl $template -Dsonar.token=$env:SONAR_TOKEN
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "⚠️  $template falló, continuando con el siguiente..." -ForegroundColor Yellow
    }
    
    Start-Sleep -Seconds 2  # Pequeña pausa entre análisis
}

Write-Host "` Análisis completado para todos los templates" -ForegroundColor Green