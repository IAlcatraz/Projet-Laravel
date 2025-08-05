# Script de vérification rapide du projet Laravel Réservations

Write-Host "🔍 VÉRIFICATION DU PROJET LARAVEL RÉSERVATIONS" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan

# Vérifier les fichiers essentiels
Write-Host "`n✅ Vérification des fichiers..." -ForegroundColor Green
if (Test-Path ".env") { 
    Write-Host "   ✓ .env configuré" -ForegroundColor Green 
} else { 
    Write-Host "   ❌ .env manquant" -ForegroundColor Red 
}

if (Test-Path "database/database.sqlite") { 
    Write-Host "   ✓ Base SQLite présente" -ForegroundColor Green 
} else { 
    Write-Host "   ❌ Base SQLite manquante" -ForegroundColor Red 
}

if (Test-Path "vendor") { 
    Write-Host "   ✓ Dépendances Composer installées" -ForegroundColor Green 
} else { 
    Write-Host "   ❌ Faire: composer install" -ForegroundColor Red 
}

if (Test-Path "node_modules") { 
    Write-Host "   ✓ Dépendances NPM installées" -ForegroundColor Green 
} else { 
    Write-Host "   ❌ Faire: npm install" -ForegroundColor Red 
}

# Vérifier la base de données
Write-Host "`n📊 Vérification de la base de données..." -ForegroundColor Yellow
try {
    $properties = php artisan tinker --execute="echo App\Models\Property::count();" 2>$null
    $users = php artisan tinker --execute="echo App\Models\User::count();" 2>$null
    $bookings = php artisan tinker --execute="echo App\Models\Booking::count();" 2>$null
    
    Write-Host "   ✓ Propriétés: $properties" -ForegroundColor Green
    Write-Host "   ✓ Utilisateurs: $users" -ForegroundColor Green
    Write-Host "   ✓ Réservations: $bookings" -ForegroundColor Green
} catch {
    Write-Host "   ⚠️ Erreur lors de la vérification de la DB" -ForegroundColor Yellow
}

Write-Host "`n🚀 Pour démarrer le site :" -ForegroundColor Cyan
Write-Host "   php artisan serve --host=127.0.0.1 --port=8888" -ForegroundColor White

Write-Host "`n🌐 Puis accéder à : http://localhost:8888" -ForegroundColor Cyan
Write-Host "`n👤 Comptes de test disponibles :" -ForegroundColor Yellow
Write-Host "   Utilisateur normal: test@example.com / password123" -ForegroundColor White
Write-Host "   Administrateur: admin@test.com / supermotdepass123" -ForegroundColor White

Write-Host "`n📋 URLs importantes :" -ForegroundColor Cyan
Write-Host "   - Site principal: http://localhost:8888" -ForegroundColor White
Write-Host "   - Dashboard: http://localhost:8888/dashboard" -ForegroundColor White
Write-Host "   - Admin Filament: http://localhost:8888/admin" -ForegroundColor White
