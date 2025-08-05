<?php

namespace App\Http\Middleware;

use Illuminate\Foundation\Http\Middleware\VerifyCsrfToken as Middleware;

class VerifyCsrfToken extends Middleware
{
    /**
     * Les URIs qui doivent être exclues de la vérification CSRF
     *
     * @var array<int, string>
     */
    protected $except = [
        // Ajouter ici les routes qui n'ont pas besoin de protection CSRF
    ];
}
