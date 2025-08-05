<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Property;

class PropertySeeder extends Seeder
{
    /**
     * Remplir la base avec des propriétés d'exemple
     */
    public function run(): void
    {
        $properties = [
            [
                'name' => 'Villa Méditerranéenne',
                'description' => 'Magnifique villa avec vue sur la mer, piscine privée et jardin luxuriant. Parfaite pour des vacances en famille ou entre amis.',
                'price_per_night' => 150.00,
            ],
            [
                'name' => 'Appartement Centre-Ville',
                'description' => 'Appartement moderne au cœur de la ville, proche de tous les commerces et transports. Idéal pour un séjour d\'affaires.',
                'price_per_night' => 80.00,
            ],
            [
                'name' => 'Chalet de Montagne',
                'description' => 'Chalet authentique en montagne, avec cheminée et terrasse panoramique. Parfait pour les amoureux de la nature.',
                'price_per_night' => 120.00,
            ],
            [
                'name' => 'Maison de Campagne',
                'description' => 'Charmante maison de campagne avec grand jardin et barbecue. Calme et tranquillité assurés.',
                'price_per_night' => 95.00,
            ],
            [
                'name' => 'Loft Industriel',
                'description' => 'Loft design dans un ancien entrepôt rénové. Espace unique avec une décoration contemporaine.',
                'price_per_night' => 110.00,
            ],
            [
                'name' => 'Studio Cosy',
                'description' => 'Petit studio bien équipé, parfait pour un court séjour. Quartier calme et bien desservi.',
                'price_per_night' => 60.00,
            ],
        ];

        foreach ($properties as $property) {
            Property::create($property);
        }
    }
}
