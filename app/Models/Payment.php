<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;

class Payment extends Model
{
    use HasFactory;
    protected $fillable = [
        'user_id',
        'amount',
        'user_subscription_id',
        'date',
    ];

    public function user(){
        return $this->hasOne(User::class, 'id', 'user_id')->withTrashed();
    }

    public function subscription(){
        return $this->hasOne(UserSubscription::class, 'id', 'user_subscription_id');
    }

    public static function createPayment($amount, $subsId, $userId=null){
        Payment::create([
            'user_id' => $userId ?? Auth::id(),
            'amount' => $amount,
            'user_subscription_id' => $subsId,
            'date' => date('Y-m-d')
        ]);
    }
}
