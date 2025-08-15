<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Payment;
use Illuminate\Http\Request;

class PaymentController extends Controller
{
    public function index(Request $request){
        try {
            if (request()->ajax()) {
                $query = Payment::with('user', 'subscription')->orderBy('id', 'desc')->get();

                return datatables()->of($query)
                    ->addIndexColumn()
                    ->addColumn('name', function($data){
                        return $data->user->name ?? "-";
                    })
                    ->addColumn('plan', function($data){
                        return $data->subscription->interval ?? "-";
                    })
                    ->addColumn('transId', function($data){
                        if($data->subscription != null && $data->subscription->source != 'in_app_ios'){
                            return $data->subscription->subscription_id ?? "-";
                        }
                        return $data->subscription->new_trans_id ?? "-";
                    })
                    ->addColumn('source', function($data){
                        if($data->subscription != null){
                            return $data->subscription->source == 'in_app_ios' ? 'InApp iOS' : 'Square';
                        }
                        return "-";
                    })
                    ->rawColumns(['name', 'plan', 'transId', 'source'])->make(true);
            }
        } catch (\Exception $ex) {
            return redirect('dashboard')->with('error', $ex->getMessage());
        }
        return view('admin.payments.index');

    }
}
