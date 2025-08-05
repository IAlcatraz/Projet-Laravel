<?php

use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\Auth;

/*
|--------------------------------------------------------------------------
| Routes Web
|--------------------------------------------------------------------------
|
| Ici on définit toutes les routes de notre app web.
| Elles sont automatiquement dans le groupe middleware 'web'
|
*/

// Page d'accueil avec redirection vers login
Route::get('/', function () {
    return redirect()->route('login');
});

// Page de login simple
Route::get('/login', function () {
    return view('auth.login');
})->name('login');

// Traitement du login
Route::post('/login', function (Illuminate\Http\Request $request) {
    $credentials = $request->validate([
        'email' => 'required|email',
        'password' => 'required',
    ]);

    if (Auth::attempt($credentials)) {
        $request->session()->regenerate();
        return redirect()->intended('dashboard');
    }

    return back()->withErrors([
        'email' => 'Ces identifiants ne correspondent pas à nos enregistrements.',
    ]);
})->name('login.store');

// Logout
Route::post('/logout', function (Illuminate\Http\Request $request) {
    Auth::logout();
    $request->session()->invalidate();
    $request->session()->regenerateToken();
    return redirect('/');
})->name('logout');

// Dashboard (tableau de bord) - Protégé par l'authentification
Route::get('/dashboard', function () {
    return view('dashboard');
})->middleware(['auth'])->name('dashboard');

// require __DIR__.'/auth.php';
