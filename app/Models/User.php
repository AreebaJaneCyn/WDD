<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Illuminate\Support\Facades\Auth;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'role_id',
        'name',
        'email',
        'phone',
        'password',
        'otp',
        'api_token',
        'fcm_token',
        'profile_image',
        'status',
        'is_active',
        'is_notify',
        'is_subscribed',
        'subscription_id',
        'is_trial_availed',
        'is_cancelled',
        'is_free',
    ];

    use HasApiTokens, HasFactory, Notifiable, SoftDeletes;

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'password',
        'remember_token',
        'wallet_amount',
    ];

    /**
     * The attributes that should be cast.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'email_verified_at' => 'datetime',
    ];

    public static function hasNotifications(){
        return Notification::where('receiver_id', Auth::id())
            ->where('is_read', 0)->count() > 0 ? 1 : 0;
    }

    public function userProducts(){
        return $this->hasMany(UserProduct::class, 'user_id', 'id');
    }

    public function subscription(){
        return $this->hasOne(UserSubscription::class, 'user_id', 'id')->orderBy('id', 'desc');
    }
}
