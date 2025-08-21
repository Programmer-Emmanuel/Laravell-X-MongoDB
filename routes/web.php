<?php

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Route;

// Route::post('/api/users', function (Request $request) {
//     $validated = $request->validate([
//         'name' => 'required|string|max:255',
//         'email' => 'required|email|unique:users',
//         'password' => 'required|min:6',
//     ]);

//     $user = new User();
//     $user->name = $validated['name'];
//     $user->email = $validated['email'];
//     $user->password = $validated['password'];
//     $user->save();

//     return response()->json([
//         'success' => true,
//         'user' => $user
//     ]);
// });


Route::get('/api/users', function () {
    $users = User::all(); // récupère tous les documents de la collection 'users'

    return response()->json([
        'success' => true,
        'users' => $users
    ]);
});

Route::get('/', function(){
    return view('welcome');
});
