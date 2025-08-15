<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class SubscriptionHistory extends Model
{
    use HasFactory;
    protected $fillable = [
        'subscription_id',
        'user_id',
        'status',
        'sub_status',
        'product_id',
        'amount',
        'purchase_date',
        'trans_id',
        'source',
    ];

    public static function createRecord(
        $subsId, $status, $subStatus, $productId, $amount, $transId, $userId=null, $purchaseDate=null, $source="")
    {
        return SubscriptionHistory::create([
            'subscription_id' => $subsId,
            'user_id' => $userId,
            'status' => $status,
            'sub_status' => $subStatus,
            'product_id' => $productId,
            'amount' => $amount,
            'purchase_date' => $purchaseDate,
            'trans_id' => $transId,
            'source' => $source,
        ]);
    }
}
