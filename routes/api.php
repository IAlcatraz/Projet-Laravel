<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Routes API
|--------------------------------------------------------------------------
|
| Routes pour l'API de notre app. Elles sont dans le groupe 'api'
| et préfixées automatiquement par /api
|
*/

// Route pour récupérer les infos de l'utilisateur connecté
Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});
