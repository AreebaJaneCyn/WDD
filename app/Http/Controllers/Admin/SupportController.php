<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Setting;
use App\Models\Support;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Validator;

class SupportController extends Controller
{

    public function index(Request $request){
        try {
            if (request()->ajax()) {
                $query = Support::orderBy('id', 'desc')->get();

                return datatables()->of($query)
                    ->addIndexColumn()
                    ->editColumn('description', function($data){
                        return '<p style="width:50%;text-wrap:wrap;">'.$data->description.'</p>';
                    })
                    // ->addColumn('action', function ($data) {
                    //     return '
                    //         <a class="btn btn-sm btn-info" href="'.route('admin.userProducts', $data->id).'" title="Products" data-id="'.$data->id.'"><i class="bx bx-list-ul me-1"></i> Products</a>&nbsp;
                    //         <button class="btn btn-sm btn-warning deleteRecord" title="Delete" data-id="'.$data->id.'"><i class="bx bx-trash me-1"></i> Delete</button>&nbsp;';


                    // })
                    ->rawColumns(['description'])->make(true);
            }
        } catch (\Exception $ex) {
            return redirect('dashboard')->with('error', $ex->getMessage());
        }
        return view('admin.support-queries');

    }

    public function supportQuery(Request $request){
        if($request->method() == 'POST'){
            $validator = Validator::make($request->all(), [
                'name' => 'required',
                'email' => 'required|email',
                'description' => 'required'
            ]);

            if ($validator->fails()){
                return redirect()->back()->withErrors($validator->errors())->withInput();
            }

            Support::create([
                'name' => $request->name,
                'email' => $request->email,
                'description' => $request->description
            ]);

            $setting = Setting::first();

            try {
                $mailData = array(
                    'to' => $setting->email,
                    'name' => $request->name,
                    'email' => $request->email,
                    'description' => $request->description
                );
    
                Mail::send('emails.contact-us', $mailData, function ($message) use($mailData){
                    $message->to($mailData['to'])->subject("Support Query");
                });
                //return redirect()->back()->with('success', 'Your request submitted to admin');
            } catch (\Exception $ex){
                Log::error('Error while sending support query', array('error' => $ex->getMessage()));
                Log::info("Request Data", array('data' => $request->all()));
            }
            return redirect()->back()->with('success', 'Your query submitted to admin');
        }
        return view('support');
    }
}
