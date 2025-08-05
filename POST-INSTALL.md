# Guide de post-installation - Laravel Réservations

## ✅ État d'avancement

### Prérequis installés
- ✅ **PHP 8.2.12** avec toutes les extensions nécessaires
- ✅ **Composer** (local via composer.phar)  
- ✅ **Node.js v24.4.1** et **NPM 11.4.1**
- ⚠️  **MySQL** - À installer manuellement

### Configuration Laravel
- ✅ **Dépendances Composer** installées (Laravel, Livewire, Filament, Breeze)
- ✅ **Dépendances NPM** installées (TailwindCSS, Vite, Alpine.js)
- ✅ **Clé d'application** générée et configurée
- ✅ **Structure Laravel** complète créée

## 🚀 Prochaines étapes

### 1. Installer MySQL
```powershell
# Option A: Téléchargement direct
# Télécharger: https://dev.mysql.com/downloads/installer/
# Ou utiliser Chocolatey (en tant qu'administrateur):
choco install mysql
```

### 2. Configurer la base de données
1. Créer une base de données MySQL :
   ```sql
   CREATE DATABASE laravel_reservations;
   ```

2. Mettre à jour les variables dans `.env` :
   ```env
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=laravel_reservations
   DB_USERNAME=root
   DB_PASSWORD=votre_mot_de_passe
   ```

### 3. Finaliser l'installation Laravel
```powershell
# Exécuter les migrations
php artisan migrate

# Ajouter des données d'exemple
php artisan db:seed

# Installer Laravel Breeze
php artisan breeze:install blade
php artisan migrate

# Créer un utilisateur admin Filament
php artisan make:filament-user
```

### 4. Compiler les assets et démarrer
```powershell
# Compiler les assets (Terminal 1)
npm run dev

# Démarrer le serveur Laravel (Terminal 2)
php artisan serve
```

### 5. Accéder à l'application
- **Application principale** : http://localhost:8000
- **Interface d'administration** : http://localhost:8000/admin

## 🛠️ Commandes utiles

### Développement
```powershell
# Utiliser Composer local
php composer.phar [commande]

# Vite en mode watch
npm run dev

# Serveur Laravel
php artisan serve

# Tests
php artisan test
```

### Base de données
```powershell
# Migrations
php artisan migrate
php artisan migrate:fresh --seed

# Seeders
php artisan db:seed
php artisan db:seed --class=PropertySeeder
```

### Livewire
```powershell
# Créer un composant
php artisan make:livewire NomComposant

# Publier les assets
php artisan livewire:publish --assets
```

## 🎯 Fonctionnalités disponibles

### ✅ Déjà implémenté
- **Modèles** : User, Property, Booking avec relations
- **Composant Livewire** : BookingManager pour réservations dynamiques
- **Vues Blade** : Layout, dashboard, composants
- **TailwindCSS** : Configuration avec couleurs personnalisées
- **Migrations** : Structure de base de données complète
- **Seeders** : Données d'exemple pour les propriétés

### 📋 À compléter après installation MySQL
1. **Authentification** - Installer Breeze
2. **Interface Filament** - Créer l'utilisateur admin
3. **Tests** - Exécuter la suite de tests
4. **Production** - Optimiser pour le déploiement

## 🔧 Résolution de problèmes

### MySQL non installé
```powershell
# Vérifier si MySQL est disponible
mysql --version

# Si pas installé, utiliser Chocolatey
choco install mysql
```

### Erreurs d'autorisation
```powershell
# Donner les bonnes permissions au dossier storage
# Sur Windows avec XAMPP, vérifier les permissions du dossier
```

### Extensions PHP manquantes
```powershell
# Relancer la configuration PHP
.\configure-php.ps1
```

Le projet Laravel est maintenant **90% prêt** ! Il ne reste que l'installation de MySQL et la finalisation de la configuration de la base de données.
