Write-Host "Building Node-Express Template with pnpm..." -ForegroundColor Cyan

$TemplatePath = ".\templates\template-node-express"
Write-Host "Building from: $TemplatePath" -ForegroundColor Yellow

# 1. Verify Docker is running
try {
    docker version *>$null
} catch {
    Write-Host "ERROR: Docker is not running!" -ForegroundColor Red
    Write-Host "Please start Docker Desktop and try again." -ForegroundColor Yellow
    exit 1
}

# 2. Check for required files
$requiredFiles = @("$TemplatePath\package.json", "$TemplatePath\pnpm-lock.yaml", "$TemplatePath\src\app.js")
foreach ($file in $requiredFiles) {
    if (-not (Test-Path $file)) {
        Write-Host "ERROR: Required file missing: $file" -ForegroundColor Red
        exit 1
    }
}

# 3. Build Docker image with optimized context
Write-Host "2. Building Docker image with pnpm..." -ForegroundColor Yellow
Write-Host "   Context size should be < 10MB (not 275MB!)" -ForegroundColor Cyan

docker build -f "$TemplatePath\Dockerfile" -t template-node-express "$TemplatePath"

if ($LASTEXITCODE -ne 0) {
    Write-Host "Docker build failed!" -ForegroundColor Red
    exit 1
}

Write-Host "Node-Express Template built successfully!" -ForegroundColor Green
Write-Host "Image: template-node-express" -ForegroundColor White
Write-Host "To run: docker run -p 3000:3000 template-node-express" -ForegroundColor White
Write-Host "To test health: curl http://localhost:3000/health" -ForegroundColor White