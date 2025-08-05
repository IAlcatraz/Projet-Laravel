# Script d'installation automatique pour Laravel Réservations
# Usage: ./install.ps1

Write-Host "=== Installation Laravel Réservations ===" -ForegroundColor Cyan

# Vérifier les prérequis
Write-Host "Vérification des prérequis..." -ForegroundColor Yellow

if (!(Get-Command composer -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Composer n'est pas installé. Veuillez l'installer depuis https://getcomposer.org/" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Composer trouvé" -ForegroundColor Green

if (!(Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Node.js n'est pas installé. Veuillez l'installer depuis https://nodejs.org/" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Node.js trouvé" -ForegroundColor Green

if (!(Get-Command php -ErrorAction SilentlyContinue)) {
    Write-Host "❌ PHP n'est pas installé. Veuillez l'installer (version 8.1 minimum)" -ForegroundColor Red
    exit 1
}
Write-Host "✅ PHP trouvé" -ForegroundColor Green

# Installation des dépendances
Write-Host "`nInstallation des dépendances..." -ForegroundColor Yellow

try {
    Write-Host "Installation des packages Composer..." -ForegroundColor Blue
    composer install --no-interaction --prefer-dist --optimize-autoloader
    
    Write-Host "Installation des packages NPM..." -ForegroundColor Blue
    npm install
    
    # Configuration Laravel
    if (Test-Path ".env") {
        Write-Host ".env existe déjà" -ForegroundColor Yellow
    } else {
        Write-Host "Copie du fichier .env.example..." -ForegroundColor Blue
        Copy-Item ".env.example" ".env"
    }
    
    Write-Host "Génération de la clé d'application..." -ForegroundColor Blue
    php artisan key:generate --ansi
    
    Write-Host "`n✅ Installation terminée avec succès !" -ForegroundColor Green
    
    Write-Host "`n=== Étapes suivantes ===" -ForegroundColor Cyan
    Write-Host "1. Configurez votre base de données dans le fichier .env" -ForegroundColor White
    Write-Host "2. Lancez 'php artisan migrate' pour créer les tables" -ForegroundColor White
    Write-Host "3. Lancez 'php artisan db:seed' pour ajouter des données d'exemple" -ForegroundColor White
    Write-Host "4. Lancez 'npm run dev' pour compiler les assets" -ForegroundColor White
    Write-Host "5. Lancez 'php artisan serve' pour démarrer le serveur" -ForegroundColor White
    Write-Host "6. Accédez à http://localhost:8000" -ForegroundColor White
    
    Write-Host "`n=== Pour l'administration Filament ===" -ForegroundColor Cyan
    Write-Host "Lancez 'php artisan make:filament-user' pour créer un admin" -ForegroundColor White
    Write-Host "Puis accédez à http://localhost:8000/admin" -ForegroundColor White
    
} catch {
    Write-Host "❌ Erreur lors de l'installation: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
