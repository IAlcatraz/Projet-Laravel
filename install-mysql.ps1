# Installation simplifiée de MySQL via XAMPP
# Usage: ./install-mysql.ps1

Write-Host "=== Installation MySQL pour Laravel ===" -ForegroundColor Cyan

# Vérifier si MySQL/MariaDB est déjà disponible via XAMPP
Write-Host "Vérification de MySQL/MariaDB..." -ForegroundColor Blue

# Chemins possibles pour XAMPP
$xamppPaths = @(
    "C:\xampp\mysql\bin\mysql.exe",
    "C:\XAMPP\mysql\bin\mysql.exe", 
    "D:\xampp\mysql\bin\mysql.exe",
    "C:\Program Files\XAMPP\mysql\bin\mysql.exe"
)

$mysqlFound = $false
$mysqlPath = ""

foreach ($path in $xamppPaths) {
    if (Test-Path $path) {
        $mysqlFound = $true
        $mysqlPath = $path
        Write-Host "✅ MySQL trouvé dans XAMPP: $path" -ForegroundColor Green
        break
    }
}

if ($mysqlFound) {
    # Tester la connexion MySQL
    Write-Host "Test de connexion MySQL..." -ForegroundColor Blue
    try {
        $mysqlDir = Split-Path $mysqlPath
        $env:PATH = "$mysqlDir;$env:PATH"
        
        # Tester si le service MySQL fonctionne
        $testResult = & $mysqlPath "--version" 2>$null
        if ($testResult) {
            Write-Host "✅ MySQL opérationnel: $testResult" -ForegroundColor Green
            
            # Créer la base de données si possible
            Write-Host "`nCréation de la base de données Laravel..." -ForegroundColor Blue
            $createDb = @"
CREATE DATABASE IF NOT EXISTS laravel_reservations CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
"@
            
            try {
                $createDb | & $mysqlPath "-u" "root" "--password=" 2>$null
                Write-Host "✅ Base de données 'laravel_reservations' créée" -ForegroundColor Green
            } catch {
                Write-Host "⚠️  Impossible de créer la base automatiquement" -ForegroundColor Yellow
                Write-Host "Veuillez la créer manuellement avec phpMyAdmin ou MySQL Workbench" -ForegroundColor Yellow
            }
        }
    } catch {
        Write-Host "⚠️  MySQL installé mais service possiblement arrêté" -ForegroundColor Yellow
        Write-Host "Démarrez XAMPP Control Panel et activez MySQL" -ForegroundColor Blue
    }
} else {
    Write-Host "❌ MySQL/XAMPP non trouvé" -ForegroundColor Red
    Write-Host "`nOptions d'installation:" -ForegroundColor Yellow
    Write-Host "1. Télécharger XAMPP (recommandé): https://www.apachefriends.org/download.html" -ForegroundColor White
    Write-Host "2. Télécharger MySQL direct: https://dev.mysql.com/downloads/installer/" -ForegroundColor White
    Write-Host "3. Utiliser Docker: docker run --name mysql-laravel -e MYSQL_ROOT_PASSWORD=password -p 3306:3306 -d mysql:8" -ForegroundColor White
    
    $choice = Read-Host "`nVoulez-vous télécharger XAMPP automatiquement? (O/N)"
    
    if ($choice -eq "O" -or $choice -eq "o") {
        Write-Host "`nTéléchargement de XAMPP..." -ForegroundColor Blue
        $xamppUrl = "https://sourceforge.net/projects/xampp/files/XAMPP%20Windows/8.2.12/xampp-windows-x64-8.2.12-0-VS16-installer.exe"
        $xamppInstaller = "xampp-installer.exe"
        
        try {
            Invoke-WebRequest -Uri $xamppUrl -OutFile $xamppInstaller -UseBasicParsing
            Write-Host "✅ XAMPP téléchargé" -ForegroundColor Green
            Write-Host "Lancez l'installation: .\$xamppInstaller" -ForegroundColor Yellow
            Write-Host "Puis relancez ce script" -ForegroundColor Yellow
        } catch {
            Write-Host "❌ Erreur de téléchargement: $($_.Exception.Message)" -ForegroundColor Red
        }
    }
}

# Configuration Laravel avec les paramètres MySQL
Write-Host "`n=== Configuration Laravel ===" -ForegroundColor Cyan

$envContent = Get-Content ".env" -ErrorAction SilentlyContinue
if ($envContent) {
    Write-Host "Mise à jour du fichier .env..." -ForegroundColor Blue
    
    # Paramètres MySQL recommandés
    $mysqlConfig = @"
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=laravel_reservations
DB_USERNAME=root
DB_PASSWORD=
"@
    
    # Mettre à jour les variables DB dans .env
    $newEnvContent = $envContent | ForEach-Object {
        if ($_ -match "^DB_CONNECTION=") { "DB_CONNECTION=mysql" }
        elseif ($_ -match "^DB_HOST=") { "DB_HOST=127.0.0.1" }
        elseif ($_ -match "^DB_PORT=") { "DB_PORT=3306" }
        elseif ($_ -match "^DB_DATABASE=") { "DB_DATABASE=laravel_reservations" }
        elseif ($_ -match "^DB_USERNAME=") { "DB_USERNAME=root" }
        elseif ($_ -match "^DB_PASSWORD=") { "DB_PASSWORD=" }
        else { $_ }
    }
    
    $newEnvContent | Set-Content ".env" -Encoding UTF8
    Write-Host "✅ Configuration .env mise à jour" -ForegroundColor Green
}

Write-Host "`n=== Étapes suivantes ===" -ForegroundColor Cyan
Write-Host "1. Si XAMPP n'est pas installé, installez-le et démarrez MySQL" -ForegroundColor White
Write-Host "2. Ouvrez phpMyAdmin (http://localhost/phpmyadmin)" -ForegroundColor White
Write-Host "3. Créez la base 'laravel_reservations' si pas déjà fait" -ForegroundColor White
Write-Host "4. Lancez 'php artisan migrate' pour créer les tables" -ForegroundColor White
Write-Host "5. Lancez 'php artisan db:seed' pour ajouter des données d'exemple" -ForegroundColor White
Write-Host "6. Lancez 'npm run dev' pour compiler les assets" -ForegroundColor White
Write-Host "7. Lancez 'php artisan serve' pour démarrer le serveur" -ForegroundColor White

Write-Host "`nAppuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
