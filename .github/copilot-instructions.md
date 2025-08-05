# Instructions Copilot pour le Projet Laravel Réservations

<!-- Use this file to provide workspace-specific custom instructions to Copilot. For more details, visit https://code.visualstudio.com/docs/copilot/copilot-customization#_use-a-githubcopilotinstructionsmd-file -->

## Technologies Utilisées

Ce projet utilise les technologies suivantes :
- **Laravel 10** : Framework PHP principal
- **Laravel Breeze** : Système d'authentification
- **Livewire 3** : Composants dynamiques côté serveur
- **Filament 3** : Interface d'administration
- **TailwindCSS** : Framework CSS avec couleurs personnalisées (primary: #1E40AF, secondary: #9333EA)
- **Alpine.js** : JavaScript réactif léger
- **MySQL** : Base de données

## Structure du Projet

### Modèles
- `User` : Utilisateurs avec authentification
- `Property` : Propriétés immobilières avec nom, description, prix par nuit
- `Booking` : Réservations avec relations user/property et dates

### Composants Livewire
- `BookingManager` : Gestion complète des réservations avec sélection de propriété et vérification de disponibilité

### Vues Blade
- Layout principal dans `resources/views/layouts/app.blade.php`
- Composants réutilisables dans `resources/views/components/`
- Dashboard principal avec statistiques

## Conventions de Code

### Livewire
- Utiliser `wire:model.live` pour la réactivité en temps réel
- Implémenter `wire:click` pour les actions utilisateur
- Utiliser `dispatch()` pour les événements entre composants
- Valider les données avec `$this->validate()`

### Blade
- Utiliser les composants `<x-card>` et `<x-button>` personnalisés
- Appliquer les classes TailwindCSS avec les couleurs personnalisées
- Structurer les layouts avec `<x-app-layout>`

### Base de Données
- Relations Eloquent : belongsTo, hasMany
- Migrations avec contraintes de clés étrangères
- Casts pour les dates et décimaux

### Filament
- Interface d'administration pour la gestion des Properties et Bookings
- Formulaires et tables automatiques basés sur les modèles

## Patterns à Suivre

1. **Validation** : Toujours valider les entrées utilisateur
2. **Sécurité** : Utiliser `Auth::user()` pour les actions authentifiées
3. **Réactivité** : Implémenter la vérification de disponibilité en temps réel
4. **UX** : Afficher des messages de confirmation/erreur clairs
5. **Design** : Respecter la palette de couleurs personnalisée TailwindCSS
