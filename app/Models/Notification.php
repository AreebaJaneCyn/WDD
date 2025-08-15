<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Notification extends Model
{
    use HasFactory;
    protected $fillable = [
        'receiver_id',
        'title',
        'content',
        'is_read',
    ];

    protected $appends = ['received_at'];

    public function getReceivedAtAttribute()
    {
        return $this->created_at->diffForHumans();
    }

    public static function store($receiverId, $title, $content){
        Notification::create([
            'receiver_id' => $receiverId,
            'title' => $title,
            'content' => $content,
            'is_read' => 0
        ]);
    }
}
