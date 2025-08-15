<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class UserOrderTemplate extends Model
{
    use HasFactory;
    protected $fillable = [
        'user_id',
        'customer_id',
        'order_template_id',
        'location_id',
    ];
}
