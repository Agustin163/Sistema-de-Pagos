# Script para conectar el repositorio local con GitHub
# Uso: .\setup-github.ps1 -RepoUrl "https://github.com/USUARIO/robles-payment.git"

param(
    [Parameter(Mandatory=$true)]
    [string]$RepoUrl
)

Write-Host "🔗 Conectando repositorio local con GitHub..." -ForegroundColor Cyan

# Verificar si ya existe un remote origin
$existingRemote = git remote get-url origin 2>$null
if ($existingRemote) {
    Write-Host "⚠️  Ya existe un remote 'origin': $existingRemote" -ForegroundColor Yellow
    $replace = Read-Host "¿Deseas reemplazarlo? (s/n)"
    if ($replace -eq "s" -or $replace -eq "S") {
        git remote set-url origin $RepoUrl
        Write-Host "✅ Remote actualizado" -ForegroundColor Green
    } else {
        Write-Host "❌ Operación cancelada" -ForegroundColor Red
        exit
    }
} else {
    git remote add origin $RepoUrl
    Write-Host "✅ Remote agregado" -ForegroundColor Green
}

# Cambiar a rama main si no está ya
$currentBranch = git branch --show-current
if ($currentBranch -ne "main") {
    git branch -M main
    Write-Host "✅ Rama cambiada a 'main'" -ForegroundColor Green
}

# Hacer push
Write-Host "📤 Subiendo código a GitHub..." -ForegroundColor Cyan
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ ¡Código subido exitosamente!" -ForegroundColor Green
    Write-Host "🔗 Repositorio: $RepoUrl" -ForegroundColor Cyan
} else {
    Write-Host "❌ Error al subir el código. Verifica:" -ForegroundColor Red
    Write-Host "   - Que el repositorio exista en GitHub" -ForegroundColor Yellow
    Write-Host "   - Que tengas permisos de escritura" -ForegroundColor Yellow
    Write-Host "   - Que estés autenticado (git config --global user.name y user.email)" -ForegroundColor Yellow
}

