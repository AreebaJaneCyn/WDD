<?php

namespace App\Http\Controllers\Admin;
use App\Http\Controllers\Controller;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;
use Maatwebsite\Excel\Facades\Excel;
use App\Imports\ManufacturerImport;

class ImportController extends Controller
{

    public function import(Request $request)
    {
        // dd($request->all());
        $file = $request->file('file');

        try {
            ini_set('max_execution_time', '360');
            ini_set('max_input_time', '300');
            ini_set('memory_limit', '1024M');
            ini_set('post_max_size', '1024M');
            ini_set('upload_max_filesize', '10M');
            $msg = "";
            
            Excel::import(new ManufacturerImport, $file);
            $msg = "Manufacturer imported successfully";

            $this->sendPushNotification('New Manufacturers', 'We have added some new manufacturers');

            return redirect()->back()->with('success', $msg);
        }catch (\Exception $ex){
            Log::error("Error occurred while importing data in controller: ",
                array('exception' => $ex->getMessage(). " - ".$ex->getLine()));
            return redirect()->back()->with('error', "Something went wrong");
        }
    }
}
