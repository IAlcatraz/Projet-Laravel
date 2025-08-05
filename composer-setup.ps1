# Script de téléchargement et configuration de Composer
# Usage: ./composer-setup.ps1

Write-Host "=== Installation et configuration de Composer ===" -ForegroundColor Cyan

# Vérifier si PHP est installé
if (-not (Get-Command php -ErrorAction SilentlyContinue)) {
    Write-Host "❌ PHP doit être installé avant Composer" -ForegroundColor Red
    Write-Host "Exécutez d'abord ./check-requirements.ps1" -ForegroundColor Yellow
    exit 1
}

# Vérifier si Composer est déjà installé globalement
if (Get-Command composer -ErrorAction SilentlyContinue) {
    Write-Host "✅ Composer déjà installé globalement" -ForegroundColor Green
    $composerVersion = composer --version
    Write-Host "$composerVersion" -ForegroundColor Blue
    exit 0
}

Write-Host "Téléchargement de Composer..." -ForegroundColor Blue

# Télécharger l'installateur Composer
$installerUrl = "https://getcomposer.org/installer"
$installerPath = "composer-setup.php"

try {
    Invoke-WebRequest -Uri $installerUrl -OutFile $installerPath -UseBasicParsing
    Write-Host "✅ Installateur téléchargé" -ForegroundColor Green
} catch {
    Write-Host "❌ Erreur lors du téléchargement: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Vérifier l'intégrité de l'installateur
Write-Host "Vérification de l'intégrité..." -ForegroundColor Blue
$expectedSig = Invoke-WebRequest -Uri "https://composer.github.io/installer.sig" -UseBasicParsing | Select-Object -ExpandProperty Content
$actualSig = (Get-FileHash $installerPath -Algorithm SHA384).Hash.ToLower()

if ($expectedSig -eq $actualSig) {
    Write-Host "✅ Intégrité vérifiée" -ForegroundColor Green
} else {
    Write-Host "❌ Échec de la vérification d'intégrité" -ForegroundColor Red
    Remove-Item $installerPath -Force
    exit 1
}

# Installer Composer
Write-Host "Installation de Composer..." -ForegroundColor Blue
try {
    php $installerPath --install-dir=. --filename=composer
    Write-Host "✅ Composer installé localement" -ForegroundColor Green
} catch {
    Write-Host "❌ Erreur lors de l'installation: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
} finally {
    # Nettoyer l'installateur
    Remove-Item $installerPath -Force -ErrorAction SilentlyContinue
}

# Vérifier l'installation
if (Test-Path "composer.phar") {
    Write-Host "✅ composer.phar créé avec succès" -ForegroundColor Green
    
    # Tester Composer
    $composerVersion = php composer.phar --version
    Write-Host "$composerVersion" -ForegroundColor Blue
    
    # Créer un fichier batch pour faciliter l'utilisation
    $batchContent = @"
@echo off
php "%~dp0composer.phar" %*
"@
    $batchContent | Set-Content "composer.bat" -Encoding ASCII
    Write-Host "✅ composer.bat créé pour faciliter l'utilisation" -ForegroundColor Green
} else {
    Write-Host "❌ Échec de l'installation de Composer" -ForegroundColor Red
    exit 1
}

Write-Host "`n=== Installation Composer terminée ===" -ForegroundColor Cyan
Write-Host "Vous pouvez maintenant utiliser:" -ForegroundColor Yellow
Write-Host "- php composer.phar [commande]" -ForegroundColor White
Write-Host "- .\composer.bat [commande] (Windows)" -ForegroundColor White

# Test avec les dépendances Laravel
Write-Host "`nTest de Composer avec le projet Laravel..." -ForegroundColor Blue
if (Test-Path "composer.json") {
    try {
        Write-Host "Installation des dépendances Laravel..." -ForegroundColor Yellow
        php composer.phar install --no-interaction --prefer-dist
        Write-Host "✅ Dépendances Laravel installées avec succès" -ForegroundColor Green
    } catch {
        Write-Host "⚠️  Erreur lors de l'installation des dépendances: $($_.Exception.Message)" -ForegroundColor Yellow
        Write-Host "Vérifiez votre configuration PHP avec ./configure-php.ps1" -ForegroundColor Blue
    }
} else {
    Write-Host "composer.json non trouvé - normal si c'est la première installation" -ForegroundColor Yellow
}
