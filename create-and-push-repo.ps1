# Script para crear repositorio en GitHub y subir el código
# Requiere: GitHub CLI (gh) instalado o token de acceso personal

param(
    [string]$RepoName = "robles-payment",
    [string]$GitHubUser = "Agustín163",
    [string]$Visibility = "public"
)

$ErrorActionPreference = "Stop"

Write-Host "🚀 Creando y subiendo repositorio a GitHub..." -ForegroundColor Cyan
Write-Host ""

# Verificar si GitHub CLI está instalado
$ghInstalled = $false
try {
    $null = gh --version 2>$null
    $ghInstalled = $true
    Write-Host "✅ GitHub CLI detectado" -ForegroundColor Green
} catch {
    Write-Host "⚠️  GitHub CLI no encontrado" -ForegroundColor Yellow
}

# Método 1: Intentar con GitHub CLI
if ($ghInstalled) {
    Write-Host ""
    Write-Host "📦 Intentando crear repositorio con GitHub CLI..." -ForegroundColor Cyan
    
    try {
        # Verificar autenticación
        $authStatus = gh auth status 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ Autenticado con GitHub CLI" -ForegroundColor Green
            
            # Crear repositorio
            Write-Host "🔨 Creando repositorio: $RepoName..." -ForegroundColor Cyan
            if ($Visibility -eq "private") {
                gh repo create $RepoName --private --source=. --remote=origin --push
            } else {
                gh repo create $RepoName --public --source=. --remote=origin --push
            }
            
            if ($LASTEXITCODE -eq 0) {
                Write-Host ""
                Write-Host "✅ ¡Repositorio creado y código subido exitosamente!" -ForegroundColor Green
                Write-Host "🔗 URL: https://github.com/$GitHubUser/$RepoName" -ForegroundColor Cyan
                exit 0
            }
        } else {
            Write-Host "⚠️  No autenticado con GitHub CLI. Ejecuta: gh auth login" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "❌ Error con GitHub CLI: $_" -ForegroundColor Red
    }
}

# Método 2: Instrucciones manuales
Write-Host ""
Write-Host ("=" * 60) -ForegroundColor Cyan
Write-Host "INSTRUCCIONES MANUALES" -ForegroundColor Yellow
Write-Host ("=" * 60) -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Crea el repositorio en GitHub:" -ForegroundColor White
Write-Host "   👉 Ve a: https://github.com/new" -ForegroundColor Cyan
Write-Host "   👉 Nombre: $RepoName" -ForegroundColor Cyan
Write-Host "   👉 Visibilidad: $Visibility" -ForegroundColor Cyan
Write-Host "   👉 NO marques 'Initialize with README'" -ForegroundColor Yellow
Write-Host "   👉 Click en 'Create repository'" -ForegroundColor Cyan
Write-Host ""
Write-Host "2. Una vez creado, ejecuta estos comandos:" -ForegroundColor White
Write-Host ""
Write-Host "   git remote add origin https://github.com/$GitHubUser/$RepoName.git" -ForegroundColor Green
Write-Host "   git push -u origin main" -ForegroundColor Green
Write-Host ""
Write-Host "3. O ejecuta este script nuevamente después de crear el repo:" -ForegroundColor White
Write-Host "   .\create-and-push-repo.ps1 -RepoName '$RepoName' -GitHubUser '$GitHubUser'" -ForegroundColor Cyan
Write-Host ""

# Verificar si ya existe un remote
$existingRemote = git remote get-url origin 2>$null
if ($existingRemote) {
    Write-Host "⚠️  Ya existe un remote 'origin': $existingRemote" -ForegroundColor Yellow
    $push = Read-Host "¿Deseas hacer push ahora? (s/n)"
    if ($push -eq "s" -or $push -eq "S") {
        Write-Host "📤 Subiendo código..." -ForegroundColor Cyan
        git push -u origin main
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ ¡Código subido exitosamente!" -ForegroundColor Green
            Write-Host "🔗 Repositorio: $existingRemote" -ForegroundColor Cyan
        }
    }
} else {
    Write-Host "💡 Después de crear el repo, ejecuta:" -ForegroundColor Yellow
    Write-Host "   git remote add origin https://github.com/$GitHubUser/$RepoName.git" -ForegroundColor Green
    Write-Host "   git push -u origin main" -ForegroundColor Green
}

