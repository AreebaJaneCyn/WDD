<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;

class UserCard extends Model
{
    use HasFactory;
    protected $fillable = [
        'user_id',
        'customer_id',
        'card_id',
        'pm_id',
        'last4',
        'type',
        'holder_name',
        'is_default',
    ];


    public static function createCard($customerId, $cardId, $pmId, $last4, $type, $holderName, $isDefault=0){
        return UserCard::create([
            'user_id' => Auth::id(),
            'customer_id' => $customerId,
            'card_id' => $cardId,
            'pm_id' => $pmId,
            'last4' => $last4,
            'type' => $type,
            'holder_name' => $holderName,
            'is_default' => $isDefault,
        ]);
    }

    public static function checkUserCardExistsAny(){
        return UserCard::where('user_id', Auth::id())->count();
    }

    public static function getUserCards($userId){
        return UserCard::where('user_id', $userId)->get();
    }
}
