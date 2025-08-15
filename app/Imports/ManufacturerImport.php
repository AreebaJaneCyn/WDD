<?php
namespace App\Imports;

use App\Models\Manufacturer;
//use App\Models\Vendor;
use Maatwebsite\Excel\Concerns\ToModel;
use Maatwebsite\Excel\Concerns\WithHeadingRow;

class ManufacturerImport implements ToModel
{
    public function model(array $row)
    {
        if(isset($row[1]) && $row[1] != 'companies'){
            $ifAlreadyExists = Manufacturer::where('name', $row[1])->count();
            if($ifAlreadyExists < 1){
                return new Manufacturer([
                    'name' => $row[1],
                    'web_url' => $row[2] ?? "",
                    'warranty_claim_url' => $row[2] ?? "",
                    'logo' => '',
                ]);
            }
        }
    }
}
