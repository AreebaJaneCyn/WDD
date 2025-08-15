<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class UserSubscription extends Model
{
    use HasFactory;
    protected $fillable = [
        'user_id',
        'plan_id',
        'subscription_id',
        'new_trans_id',
        'start_date',
        'status',
        'notification_type',
        'notification_sub_type',
        'amount',
        'title',
        'interval',
        'source',
        'apple_id',
        'is_auto_renew',
        'notify_date_time',
        'is_restored',
        'restored_with'
    ];

    public function plan(){
        return $this->hasOne(Plan::class, 'stripe_plan_id', 'plan_id');
    }

    public function user(){
        return $this->hasOne(User::class, 'user_id', 'id');
    }
}
