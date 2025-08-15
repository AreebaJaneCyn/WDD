<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ClaimRequest extends Model
{
    use HasFactory;
    protected $fillable = [
        'user_id', 'user_product_id', 'status'
    ];

    public function user(){
        return $this->hasOne(User::class, 'id', 'user_id');
    }

    public function userProduct(){
        return $this->hasOne(UserProduct::class, 'id', 'user_product_id');
    }
}
