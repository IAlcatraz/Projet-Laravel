<?php

use Illuminate\Support\Facades\Hash;
use App\Models\User;

// Mise à jour du mot de passe administrateur
$admin = User::where('email', 'admin@test.com')->first();

if ($admin) {
    $admin->password = Hash::make('supermotdepass123');
    $admin->save();
    echo "Mot de passe administrateur mis à jour avec succès\n";
    echo "Email: admin@test.com\n";
    echo "Nouveau mot de passe: supermotdepass123\n";
} else {
    echo "Utilisateur administrateur non trouvé\n";
}
