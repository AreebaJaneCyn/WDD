<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ItemWarrantyHistory extends Model
{
    use HasFactory;

    protected $table = "item_warranty_histories";

    protected $fillable = [
        'user_product_id',
        'manufacturer_id',
        'expiry_date',
        'new_expiry_date',
    ];


    public static function extendWarranty($productId, $manufacturerId, $expiryDate, $newExpiryDate){
        ItemWarrantyHistory::create([
            'user_product_id' => $productId,
            'manufacturer_id' => $manufacturerId,
            'expiry_date' => $expiryDate,
            'new_expiry_date' => $newExpiryDate,
        ]);
    }
}
