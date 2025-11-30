<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Public\TicketController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "web" middleware group. Make something great!
|
*/

Route::get('/', function () {
    return redirect()->route('tickets.create');
});

Route::get('/report', [TicketController::class, 'create'])->name('tickets.create');
Route::post('/report', [TicketController::class, 'store'])->middleware('throttle:10,1')->name('tickets.store');
