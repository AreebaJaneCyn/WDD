<?php

use App\Http\Controllers\Admin\AdminController;
use App\Http\Controllers\Admin\ManufacturerController;
use App\Http\Controllers\Admin\UsersController;
use App\Http\Controllers\Admin\ImportController;
use App\Http\Controllers\Admin\PaymentController;
use App\Http\Controllers\Admin\SupportController;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/
//Auth::routes();

Route::get('/', function () {
    return redirect(route('admin.login'));
});

Route::match(['get', 'post'],'admin/login', [AdminController::class, 'login'])->name('admin.login');
Route::prefix('admin')->name('admin.')->middleware('admin')->group(function (){
    Route::get('/dashboard', [AdminController::class, 'dashboard'])->name('dashboard');
    Route::match(['get', 'post'], '/setting', [AdminController::class, 'setting'])->name('setting');
    Route::get('/change-password', [AdminController::class, 'changePassword'])->name('changePassword');
    Route::post('/update-admin-password', [AdminController::class, 'updateAdminPassword'])->name('updateAdminPassword');

    Route::get('manufacturers', [ManufacturerController::class, 'index'])->name('manufacturers');
    Route::get('manufacturerById/{id}', [ManufacturerController::class, 'manufacturerById'])->name('manufacturerById');
    Route::post('manufacturer/add', [ManufacturerController::class, 'add'])->name('addManufacturer');
    Route::post('manufacturer/edit/{id}', [ManufacturerController::class, 'edit'])->name('editManufacturer');
    Route::delete('manufacturer/destroy/{id}', [ManufacturerController::class, 'destroy'])->name('destroyManufacturer');
    Route::post('manufacturer/update-affiliation/{id}', [ManufacturerController::class, 'updateAffiliation'])->name('updateAffiliation');

    Route::get('users', [UsersController::class, 'index'])->name('users');
    Route::delete('user/destroy/{id}', [UsersController::class, 'destroy'])->name('destroyUser');
    Route::post('user/update-to-free', [UsersController::class, 'freeSubscribe'])->name('freeSubscribe');

    Route::get('user/products/{id}', [UsersController::class, 'userProducts'])->name('userProducts');
    Route::get('user/product-detail/{id}', [UsersController::class, 'productDetail'])->name('productDetail');
    Route::delete('user/product/destroy/{id}', [UsersController::class, 'destroyProduct'])->name('destroyProduct');

    Route::get('/import', [ImportController::class, 'index'])->name('import.index');
    Route::post('/import', [ImportController::class, 'import'])->name('import.excel');

    Route::get('support-queries', [SupportController::class, 'index'])->name('supportQueries');
    Route::get('payments', [PaymentController::class, 'index'])->name('payments');

});
Route::patch('/fcm-token', [AdminController::class, 'updateToken'])->name('fcmToken');
Route::get('test-notification', [AdminController::class, 'testNotification']);
Route::get('logout', function (){
   Auth::logout();
    return redirect(route('admin.login'));
});

Route::get('privacy-policy', function (){
     return view('privacy-policy');
});

Route::get('terms-conditions', function (){
    return view('terms-conditions');
});

Route::match(['get', 'post'], 'delete-request', [UsersController::class, 'deleteUserData'])->name('deleteUserData');
Route::match(['get', 'post'], 'support', [SupportController::class, 'supportQuery'])->name('support');