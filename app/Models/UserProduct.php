<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class UserProduct extends Model
{
    use HasFactory, SoftDeletes;
    protected $fillable = [
        'user_id',
        'manufacturer_id',
        'name',
        'purchase_date',
        'expiry_date',
        'warranty_card_number',
        'model_number',
        'serial_number',
        'store_purchased',
        'description',
        'qr_description',
        'is_expired',
        'is_extended',
    ];

    public function userProductImages(){
        return $this->hasMany(UserProductImage::class, 'user_product_id', 'id');
    }

    public function manufacturer(){
        return $this->belongsTo(Manufacturer::class);
    }

    public function user(){
        return $this->belongsTo(User::class);
    }
}
