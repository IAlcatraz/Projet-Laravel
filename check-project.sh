#!/bin/bash
# Script de vérification rapide du projet

echo "🔍 VÉRIFICATION DU PROJET LARAVEL RÉSERVATIONS"
echo "=============================================="

# Vérifier les fichiers essentiels
echo "✅ Vérification des fichiers..."
if [ -f ".env" ]; then echo "   ✓ .env configuré"; else echo "   ❌ .env manquant"; fi
if [ -f "database/database.sqlite" ]; then echo "   ✓ Base SQLite présente"; else echo "   ❌ Base SQLite manquante"; fi
if [ -d "vendor" ]; then echo "   ✓ Dépendances Composer installées"; else echo "   ❌ Faire: composer install"; fi
if [ -d "node_modules" ]; then echo "   ✓ Dépendances NPM installées"; else echo "   ❌ Faire: npm install"; fi

# Vérifier la base de données
echo ""
echo "📊 Vérification de la base de données..."
php artisan tinker --execute="echo 'Properties: ' . \App\Models\Property::count() . PHP_EOL; echo 'Users: ' . \App\Models\User::count() . PHP_EOL; echo 'Bookings: ' . \App\Models\Booking::count() . PHP_EOL;"

echo ""
echo "🚀 Pour démarrer le site :"
echo "   php artisan serve --host=127.0.0.1 --port=8888"
echo ""
echo "🌐 Puis accéder à : http://localhost:8888"
echo "👤 Connexion : test@example.com / password123"
