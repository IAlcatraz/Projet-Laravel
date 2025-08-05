# Script de vérification et installation des prérequis Laravel
# Usage: ./check-requirements.ps1

Write-Host "=== Vérification des prérequis Laravel Réservations ===" -ForegroundColor Cyan

# Fonction pour vérifier si un programme est installé
function Test-Command {
    param($Command)
    try {
        Get-Command $Command -ErrorAction Stop
        return $true
    }
    catch {
        return $false
    }
}

# Fonction pour télécharger un fichier
function Download-File {
    param($Url, $Output)
    try {
        Invoke-WebRequest -Uri $Url -OutFile $Output -UseBasicParsing
        return $true
    }
    catch {
        Write-Host "Erreur lors du téléchargement: $($_.Exception.Message)" -ForegroundColor Red
        return $false
    }
}

# Variables
$requirements = @{
    "PHP" = @{
        "Command" = "php"
        "MinVersion" = "8.1"
        "DownloadUrl" = "https://windows.php.net/downloads/releases/php-8.2.12-Win32-vs16-x64.zip"
        "InstallPath" = "C:\php"
    }
    "Composer" = @{
        "Command" = "composer"
        "DownloadUrl" = "https://getcomposer.org/composer-stable.phar"
        "InstallPath" = "C:\composer"
    }
    "Node.js" = @{
        "Command" = "node"
        "MinVersion" = "18.0"
        "DownloadUrl" = "https://nodejs.org/dist/v20.8.0/node-v20.8.0-x64.msi"
    }
    "MySQL" = @{
        "Command" = "mysql"
        "DownloadUrl" = "https://dev.mysql.com/get/Downloads/MySQLInstaller/mysql-installer-community-8.0.35.0.msi"
    }
}

Write-Host "`n--- Vérification des programmes installés ---" -ForegroundColor Yellow

# Vérifier PHP
Write-Host "Vérification de PHP..." -ForegroundColor Blue
if (Test-Command "php") {
    $phpVersion = php -r "echo PHP_VERSION;"
    Write-Host "✅ PHP $phpVersion trouvé" -ForegroundColor Green
    
    # Vérifier les extensions PHP nécessaires
    $requiredExtensions = @("openssl", "pdo", "mbstring", "tokenizer", "xml", "curl", "zip", "fileinfo")
    $missingExtensions = @()
    
    foreach ($ext in $requiredExtensions) {
        $result = php -m | Select-String -Pattern "^$ext$"
        if (-not $result) {
            $missingExtensions += $ext
        }
    }
    
    if ($missingExtensions.Count -gt 0) {
        Write-Host "⚠️  Extensions PHP manquantes: $($missingExtensions -join ', ')" -ForegroundColor Yellow
        $needPhpReinstall = $true
    } else {
        Write-Host "✅ Toutes les extensions PHP nécessaires sont présentes" -ForegroundColor Green
    }
} else {
    Write-Host "❌ PHP non trouvé" -ForegroundColor Red
    $needPhpInstall = $true
}

# Vérifier Composer
Write-Host "`nVérification de Composer..." -ForegroundColor Blue
if (Test-Command "composer") {
    $composerVersion = composer --version 2>$null
    Write-Host "✅ Composer trouvé: $composerVersion" -ForegroundColor Green
} else {
    Write-Host "❌ Composer non trouvé" -ForegroundColor Red
    $needComposerInstall = $true
}

# Vérifier Node.js
Write-Host "`nVérification de Node.js..." -ForegroundColor Blue
if (Test-Command "node") {
    $nodeVersion = node --version
    Write-Host "✅ Node.js $nodeVersion trouvé" -ForegroundColor Green
    
    if (Test-Command "npm") {
        $npmVersion = npm --version
        Write-Host "✅ NPM $npmVersion trouvé" -ForegroundColor Green
    }
} else {
    Write-Host "❌ Node.js non trouvé" -ForegroundColor Red
    $needNodeInstall = $true
}

# Vérifier MySQL
Write-Host "`nVérification de MySQL..." -ForegroundColor Blue
if (Test-Command "mysql") {
    try {
        $mysqlVersion = mysql --version 2>$null
        Write-Host "✅ MySQL trouvé: $mysqlVersion" -ForegroundColor Green
    } catch {
        Write-Host "⚠️  MySQL installé mais non configuré" -ForegroundColor Yellow
    }
} else {
    Write-Host "❌ MySQL non trouvé" -ForegroundColor Red
    $needMysqlInstall = $true
}

# Proposer l'installation automatique
Write-Host "`n--- Résumé ---" -ForegroundColor Yellow

if ($needPhpInstall -or $needPhpReinstall -or $needComposerInstall -or $needNodeInstall -or $needMysqlInstall) {
    Write-Host "Certains composants doivent être installés." -ForegroundColor Yellow
    
    $response = Read-Host "`nVoulez-vous procéder à l'installation automatique? (O/N)"
    
    if ($response -eq "O" -or $response -eq "o" -or $response -eq "Y" -or $response -eq "y") {
        Write-Host "`n=== Installation automatique ===" -ForegroundColor Cyan
        
        # Vérifier les privilèges administrateur
        if (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
            Write-Host "❌ Privilèges administrateur requis pour l'installation." -ForegroundColor Red
            Write-Host "Relancez PowerShell en tant qu'administrateur et réexécutez ce script." -ForegroundColor Yellow
            exit 1
        }
        
        # Installation avec Chocolatey (gestionnaire de paquets Windows)
        Write-Host "`nInstallation de Chocolatey..." -ForegroundColor Blue
        if (-not (Test-Command "choco")) {
            Set-ExecutionPolicy Bypass -Scope Process -Force
            [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
            iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
        }
        
        # Installer PHP
        if ($needPhpInstall -or $needPhpReinstall) {
            Write-Host "`nInstallation de PHP 8.2..." -ForegroundColor Blue
            choco install php -y --version=8.2.12
        }
        
        # Installer Composer
        if ($needComposerInstall) {
            Write-Host "`nInstallation de Composer..." -ForegroundColor Blue
            choco install composer -y
        }
        
        # Installer Node.js
        if ($needNodeInstall) {
            Write-Host "`nInstallation de Node.js..." -ForegroundColor Blue
            choco install nodejs -y
        }
        
        # Installer MySQL
        if ($needMysqlInstall) {
            Write-Host "`nInstallation de MySQL..." -ForegroundColor Blue
            choco install mysql -y
        }
        
        Write-Host "`n✅ Installation terminée!" -ForegroundColor Green
        Write-Host "Redémarrez votre terminal et relancez ce script pour vérifier." -ForegroundColor Yellow
        
    } else {
        Write-Host "`nInstallation annulée. Voici les liens de téléchargement manuel:" -ForegroundColor Yellow
        Write-Host "PHP 8.2: https://windows.php.net/download/" -ForegroundColor White
        Write-Host "Composer: https://getcomposer.org/download/" -ForegroundColor White
        Write-Host "Node.js: https://nodejs.org/en/download/" -ForegroundColor White
        Write-Host "MySQL: https://dev.mysql.com/downloads/installer/" -ForegroundColor White
    }
} else {
    Write-Host "✅ Tous les prérequis sont installés!" -ForegroundColor Green
    Write-Host "`nVous pouvez maintenant:" -ForegroundColor Yellow
    Write-Host "1. Configurer votre base de données MySQL" -ForegroundColor White
    Write-Host "2. Lancer './install.ps1' pour installer le projet Laravel" -ForegroundColor White
    Write-Host "3. Exécuter './start-dev.ps1' pour démarrer le serveur" -ForegroundColor White
}

Write-Host "`nAppuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
