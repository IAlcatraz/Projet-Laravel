# Script de configuration PHP pour Laravel
# Usage: ./configure-php.ps1

Write-Host "=== Configuration PHP pour Laravel ===" -ForegroundColor Cyan

# Trouver le fichier php.ini
$phpPath = Get-Command php -ErrorAction SilentlyContinue
if (-not $phpPath) {
    Write-Host "❌ PHP non trouvé dans le PATH" -ForegroundColor Red
    exit 1
}

$phpDir = Split-Path $phpPath.Source
$phpIniPath = Join-Path $phpDir "php.ini"
$phpIniDevPath = Join-Path $phpDir "php.ini-development"
$phpIniProdPath = Join-Path $phpDir "php.ini-production"

Write-Host "Répertoire PHP: $phpDir" -ForegroundColor Blue

# Créer php.ini s'il n'existe pas
if (-not (Test-Path $phpIniPath)) {
    if (Test-Path $phpIniDevPath) {
        Write-Host "Copie de php.ini-development vers php.ini..." -ForegroundColor Blue
        Copy-Item $phpIniDevPath $phpIniPath
    } elseif (Test-Path $phpIniProdPath) {
        Write-Host "Copie de php.ini-production vers php.ini..." -ForegroundColor Blue
        Copy-Item $phpIniProdPath $phpIniPath
    } else {
        Write-Host "❌ Aucun fichier php.ini template trouvé" -ForegroundColor Red
        exit 1
    }
}

Write-Host "Fichier php.ini: $phpIniPath" -ForegroundColor Blue

# Extensions nécessaires pour Laravel
$requiredExtensions = @(
    "extension=openssl",
    "extension=pdo_mysql",
    "extension=mbstring",
    "extension=tokenizer", 
    "extension=xml",
    "extension=curl",
    "extension=zip",
    "extension=fileinfo",
    "extension=intl",
    "extension=gd",
    "extension=bcmath"
)

# Lire le contenu du php.ini
$phpIniContent = Get-Content $phpIniPath

Write-Host "`nActivation des extensions nécessaires..." -ForegroundColor Yellow

$modified = $false
foreach ($extension in $requiredExtensions) {
    $extensionName = $extension.Split("=")[1]
    $commentedPattern = ";$extension"
    $activePattern = "^$extension"
    
    if ($phpIniContent -match $commentedPattern) {
        Write-Host "Activation de $extensionName..." -ForegroundColor Green
        $phpIniContent = $phpIniContent -replace $commentedPattern, $extension
        $modified = $true
    } elseif (-not ($phpIniContent -match $activePattern)) {
        Write-Host "Ajout de $extensionName..." -ForegroundColor Green
        $phpIniContent += $extension
        $modified = $true
    } else {
        Write-Host "✅ $extensionName déjà activé" -ForegroundColor Green
    }
}

# Configuration supplémentaire pour Laravel
$additionalSettings = @(
    "memory_limit = 256M",
    "max_execution_time = 300",
    "upload_max_filesize = 64M",
    "post_max_size = 64M",
    "max_input_vars = 3000"
)

Write-Host "`nConfiguration des paramètres Laravel..." -ForegroundColor Yellow

foreach ($setting in $additionalSettings) {
    $settingName = $setting.Split(" = ")[0]
    $settingValue = $setting.Split(" = ")[1]
    
    if ($phpIniContent -match "^$settingName\s*=") {
        Write-Host "Mise à jour de $settingName = $settingValue" -ForegroundColor Green
        $phpIniContent = $phpIniContent -replace "^$settingName\s*=.*", $setting
        $modified = $true
    } elseif ($phpIniContent -match "^;$settingName\s*=") {
        Write-Host "Activation de $settingName = $settingValue" -ForegroundColor Green
        $phpIniContent = $phpIniContent -replace "^;$settingName\s*=.*", $setting
        $modified = $true
    } else {
        Write-Host "Ajout de $settingName = $settingValue" -ForegroundColor Green
        $phpIniContent += $setting
        $modified = $true
    }
}

# Sauvegarder les modifications
if ($modified) {
    try {
        # Créer une sauvegarde
        $backupPath = "$phpIniPath.backup-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
        Copy-Item $phpIniPath $backupPath
        Write-Host "Sauvegarde créée: $backupPath" -ForegroundColor Yellow
        
        # Sauvegarder le nouveau contenu
        $phpIniContent | Set-Content $phpIniPath -Encoding UTF8
        Write-Host "✅ Configuration PHP mise à jour" -ForegroundColor Green
    } catch {
        Write-Host "❌ Erreur lors de la sauvegarde: $($_.Exception.Message)" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "✅ Configuration PHP déjà optimale" -ForegroundColor Green
}

# Vérifier les extensions après configuration
Write-Host "`nVérification des extensions..." -ForegroundColor Blue
$loadedExtensions = php -m

foreach ($extension in $requiredExtensions) {
    $extName = $extension.Split("=")[1]
    if ($loadedExtensions -contains $extName) {
        Write-Host "✅ $extName chargé" -ForegroundColor Green
    } else {
        Write-Host "❌ $extName non chargé" -ForegroundColor Red
    }
}

Write-Host "`n✅ Configuration PHP terminée!" -ForegroundColor Cyan
Write-Host "Redémarrez votre serveur web si nécessaire." -ForegroundColor Yellow
