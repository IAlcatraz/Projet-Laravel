# Scripts d'installation et de démarrage pour Laravel Réservations

## Installation automatique

### Script PowerShell pour Windows

```powershell
# install.ps1
# Vérifier si Composer est installé
if (!(Get-Command composer -ErrorAction SilentlyContinue)) {
    Write-Host "Composer n'est pas installé. Veuillez l'installer depuis https://getcomposer.org/"
    exit 1
}

# Vérifier si Node.js est installé
if (!(Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "Node.js n'est pas installé. Veuillez l'installer depuis https://nodejs.org/"
    exit 1
}

# Vérifier si PHP est installé
if (!(Get-Command php -ErrorAction SilentlyContinue)) {
    Write-Host "PHP n'est pas installé. Veuillez l'installer (version 8.1 minimum)"
    exit 1
}

Write-Host "Installation des dépendances Composer..." -ForegroundColor Green
composer install

Write-Host "Installation des dépendances NPM..." -ForegroundColor Green
npm install

Write-Host "Génération de la clé d'application..." -ForegroundColor Green
php artisan key:generate

Write-Host "Configuration terminée !" -ForegroundColor Green
Write-Host "Maintenant :"
Write-Host "1. Configurez votre base de données dans le fichier .env"
Write-Host "2. Lancez 'php artisan migrate' pour créer les tables"
Write-Host "3. Lancez 'php artisan db:seed' pour ajouter des données d'exemple"
Write-Host "4. Lancez 'npm run dev' pour compiler les assets"
Write-Host "5. Lancez 'php artisan serve' pour démarrer le serveur"
```

## Démarrage rapide

### Commandes essentielles

```bash
# Installation des dépendances
composer install
npm install

# Configuration
cp .env.example .env
php artisan key:generate

# Base de données
php artisan migrate
php artisan db:seed

# Assets
npm run dev

# Serveur de développement
php artisan serve
```

### Variables d'environnement importantes

```env
APP_NAME="Laravel Réservations"
APP_ENV=local
APP_DEBUG=true
APP_URL=http://localhost:8000

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=laravel_reservations
DB_USERNAME=root
DB_PASSWORD=
```

## Commandes utiles

### Développement
```bash
# Watcher pour les assets
npm run dev

# Build pour la production
npm run build

# Serveur de développement Laravel
php artisan serve

# Migrations
php artisan migrate:fresh --seed
```

### Filament
```bash
# Créer un utilisateur admin
php artisan make:filament-user

# Accéder à l'admin
# URL: http://localhost:8000/admin
```

### Livewire
```bash
# Créer un nouveau composant
php artisan make:livewire NomDuComposant

# Publier les assets Livewire
php artisan livewire:publish --assets
```

## Résolution de problèmes

### Erreurs communes

1. **Composer non trouvé**
   - Installer Composer depuis https://getcomposer.org/
   - Redémarrer le terminal

2. **PHP non trouvé**
   - Installer PHP 8.1+ avec les extensions nécessaires
   - Ajouter PHP au PATH

3. **Node.js non trouvé**
   - Installer Node.js depuis https://nodejs.org/
   - Redémarrer le terminal

4. **Erreur de base de données**
   - Vérifier que MySQL est démarré
   - Créer la base de données manuellement
   - Vérifier les credentials dans .env

5. **Erreur Vite**
   - Supprimer node_modules et package-lock.json
   - Relancer npm install
   - Vérifier la configuration Vite
