# Script de démarrage rapide pour le développement
# Usage: ./start-dev.ps1

Write-Host "=== Démarrage Laravel Réservations ===" -ForegroundColor Cyan

# Vérifier si les dépendances sont installées
if (!(Test-Path "vendor")) {
    Write-Host "❌ Dossier vendor non trouvé. Lancez d'abord ./install.ps1" -ForegroundColor Red
    exit 1
}

if (!(Test-Path "node_modules")) {
    Write-Host "❌ Dossier node_modules non trouvé. Lancez d'abord npm install" -ForegroundColor Red
    exit 1
}

Write-Host "Compilation des assets..." -ForegroundColor Blue
Start-Process "npm" -ArgumentList "run", "dev" -NoNewWindow

Start-Sleep -Seconds 2

Write-Host "Démarrage du serveur Laravel..." -ForegroundColor Blue
Write-Host "Le serveur sera accessible sur http://localhost:8000" -ForegroundColor Green
Write-Host "Appuyez sur Ctrl+C pour arrêter" -ForegroundColor Yellow

php artisan serve
