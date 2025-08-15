<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Manufacturer extends Model
{
    use HasFactory;
    protected $fillable = [
        'name',
        'is_affiliated',
        'web_url',
        'warranty_claim_url',
        'logo',
    ];

    public static function createOrUpdate($name, $isAffiliated=0, $webUrl=null, $warrantUrl=null, $logo=null, $id=null){
        return Manufacturer::updateOrCreate(
            ['id' => $id],
            [
                'name' => $name,
                'is_affiliated' => $isAffiliated,
                'web_url' => $webUrl,
                'warranty_claim_url' => $warrantUrl,
                'logo' => $logo,
            ]
        );
    }
}
