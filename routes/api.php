<?php

use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\CardController;
use App\Http\Controllers\Api\DashboardController;
use App\Http\Controllers\Api\InAppPurchaseController;
use App\Http\Controllers\Api\ProductController;
use App\Http\Controllers\Api\SquareSubscriptionController;
use App\Http\Controllers\Api\SubscriptionController;
use App\Http\Controllers\PlanController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
*/

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});
Route::get('get-constants', [DashboardController::class, 'getConstants']);//manufacturer list included in this api
Route::prefix('auth')->group(function() {
    Route::post('login', [AuthController::class, 'login']);
    Route::post('register', [AuthController::class, 'register']);
    Route::post('forgot-password', [AuthController::class, 'forgotPassword']);
    Route::post('verify-token', [AuthController::class, 'verifyToken']);
    Route::post('set-password', [AuthController::class, 'setPassword']);
    Route::post('resend-otp-token', [AuthController::class, 'resendOtpToken']);

    Route::group(['middleware' => ['auth:sanctum']], function () {
        Route::post('reset-password', [AuthController::class, 'resetPassword']);
        Route::post('update-fcm-token', [AuthController::class, 'updateFcmToken']);
        Route::post('change-password', [AuthController::class, 'changePassword']);
        //Route::post('edit-profile', [ProfileController::class, 'editProfile']);
        Route::post('logout', [AuthController::class, 'logout']);
        Route::delete('delete-account', [AuthController::class, 'deleteAccount']);
    });
    Route::get('unauthenticated', [AuthController::class, 'unauthenticatedUser'])->name('api.unauthenticated');

});

Route::prefix('user')->middleware('auth:sanctum')->group(function (){
    Route::get('dashboard', [DashboardController::class, 'index']);
    Route::post('edit-profile', [DashboardController::class, 'editProfile']);
    Route::post('add-product', [ProductController::class, 'addProduct']);
    Route::post('edit-product/{id}', [ProductController::class, 'editProduct']);
    Route::get('product-detail', [ProductController::class, 'productDetail']);
    Route::delete('delete-product/{id}', [ProductController::class, 'deleteProduct']);

    Route::post('update-notification-status', [AuthController::class, 'updateNotificationStatus']);

    Route::post('add-card', [CardController::class, 'add']);
    Route::get('cards', [CardController::class, 'retrieveCards']);
    Route::get('card-detail', [CardController::class, 'retrieveCard']);

    Route::get('current-subscription', [SubscriptionController::class, 'currentSubscription']);
    Route::post('subscribe', [SubscriptionController::class, 'subscribe']);
    Route::post('cancel-subscription', [SubscriptionController::class, 'cancelSubscription']);
    Route::post('create-plan', [PlanController::class, 'create']);
    Route::get('plans', [PlanController::class, 'getAllPlans']);

    Route::get('notifications', [DashboardController::class, 'notifications']);

    Route::post('in-app-subscribe', [InAppPurchaseController::class, 'subscribe']);
});

Route::prefix('square')->middleware('auth:sanctum')->group(function (){
    Route::get('plans', [SquareSubscriptionController::class, 'getPlans']);
    Route::post('subscribe', [SquareSubscriptionController::class, 'addPaymentMethod']);
    Route::get('current-subscription', [SquareSubscriptionController::class, 'currentSubscription']);
    Route::post('cancel-subscription', [SquareSubscriptionController::class, 'cancelSubscription']);
});

Route::post('verify-receipt', [InAppPurchaseController::class, 'verifyReceipt'])->middleware('auth:sanctum');
Route::post('handle-inapp-notification', [InAppPurchaseController::class, 'handleAppStoreNotification']);
Route::post('handle-square-notification', [SquareSubscriptionController::class, 'handleSquareNotification']);