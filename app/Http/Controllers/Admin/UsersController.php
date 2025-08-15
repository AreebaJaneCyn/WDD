<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Manufacturer;
use App\Models\User;
use App\Models\UserProduct;
use App\Models\UserProductImage;
use App\Models\DeleteAccountRequest;
use App\Models\UserSubscription;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;

class UsersController extends Controller
{
    public function index(Request $request){
        try {
            if (request()->ajax()) {
                $query = User::with('subscription')->where('role_id', 2);
                if($request->has('type') && $request->type == 'subscribers'){
                    $query = $query->where('is_subscribed', 1)->where('subscription_id', '!=', null);
                }
                if($request->has('type') && $request->type == 'cancelled'){
                    $query = $query->where('is_cancelled', 1);
                }
                
                $query = $query->orderBy('id', 'desc')->get();
                return datatables()->of($query)
                    ->addIndexColumn()
                    ->addColumn('image', function ($data){
                        $userImage = asset('admin/assets/img/avatars/5.png');
                        if ($data->profile_image != null){
                            $userImage = $data->profile_image;
                        }
                        return '<img src="'.$userImage.'" alt="Avatar" class="rounded-circle" width="35" height="35"/>';
                    })
                    ->addColumn('subscriber', function ($data){
                        if($data->is_cancelled == 1){
                            return '<span class="btn btn-sm btn-info">Cancelled</span>';
                        }
                        return $data->is_subscribed == 1
                            ? '<span class="btn btn-sm btn-primary">Yes</span>'
                            : '<span class="btn btn-sm btn-warning">No</span>';
                    })
                    ->addColumn('is_free', function ($data){
                        return $data->is_free == 1
                            ? '<span class="btn btn-sm btn-primary">Yes</span>'
                            : '<span class="btn btn-sm btn-warning">No</span>';
                    })
                    ->addColumn('plan', function ($data){
                        if($data->subscription != null){
                            return $data->subscription->title;
                        }
                        return "N/A";
                    })
                    ->addColumn('source', function($data){
                        if($data->is_subscribed == 1){
                            if($data->subscription != null && $data->subscription->source != null){
                                if($data->is_free){
                                    return 'Free';
                                }
                                return $data->subscription->source == 'in_app_ios' ? 'InApp iOS' : 'Square';
                            }
                        }
                        return "";
                    })
                    ->addColumn('action', function ($data) {
                        if($data->is_free == 0){
                            $btn = '<button class="btn btn-sm btn-success freeUser" title="Update to free user" data-id="'.$data->id.'"><i class="bx bx-check"></i></button>&nbsp;';
                        }else{
                            $btn = '<button class="btn btn-sm btn-danger freeUser" title="Disbale to free user" data-id="'.$data->id.'"><i class="bx bx-x"></i></button>&nbsp;';
                        }
                        return $btn.'
                            <a class="btn btn-sm btn-info" href="'.route('admin.userProducts', $data->id).'" title="Products" data-id="'.$data->id.'"><i class="bx bx-list-ul"></i></a>&nbsp;
                            <button class="btn btn-sm btn-warning deleteRecord" title="Delete User" data-id="'.$data->id.'"><i class="bx bx-trash"></i></button>&nbsp;';


                    })->rawColumns(['image', 'subscriber', 'is_free', 'plan', 'source', 'action'])->make(true);
            }
        } catch (\Exception $ex) {
            return redirect('dashboard')->with('error', $ex->getMessage());
        }
        return view('admin.user.index');

    }

    public function destroy(Request $request, $id){
        $data = User::find($id);
        if ($data){
            $data->delete();
            return true;
        }
        return false;
    }

    public function freeSubscribe(Request $request){
        $data = User::find($request->id);
        if($data->is_free == 0){
            $subs = UserSubscription::create([
                'user_id' => $data->id,
                'plan_id' => 'free_yearly',
                'subscription_id' => 'free_yearly_'.$data->id,
                'amount' => 99.99,
                'source' => 'free',
                'start_date' => date('Y-m-d'),
                'status' => 'ACTIVE',
                'expired_at' => '2030-01-01',
                'title' => 'Yearly',
            ]);

            $data->subscription_id = $subs->id;
        }else{ 
            UserSubscription::where('id', $data->subscription_id)->delete();
            $data->subscription_id = null;
        }

        $status = $data->is_free == 0 ? 1 : 0;
        $data->is_free = $status;
        $data->is_subscribed = $status;
        $data->save();

        return array(
            'status' => true
        );
    }

    public function userProducts(Request $request, $id){
        $user = User::findOrFail($id);
        try {
            if (request()->ajax()) {
                return datatables()->of(UserProduct::with('userProductImages')->where('user_id', $id)->orderBy('id', 'desc')->get())
                    ->addIndexColumn()
                    ->addColumn('image', function ($data){
                        $image = asset('images/placeholder.png');
                        if(!empty($data->userProductImages)){
                            $image = isset($data->userProductImages[0]) ? $data->userProductImages[0]->file_path : asset('images/placeholder.png');
                        }
                        return '<img src="'.$image.'" alt="Avatar" class="rounded-circle" width="35" height="35"/>';
                    })
                    ->editColumn('is_extended', function ($data){
                        if($data->is_extended == 1){
                            return '<button class="btn btn-sm btn-danger">Extended</button>';
                        }
                        return "";
                    })
                    ->addColumn('warranty_card_number', function ($data){
                        return '#'.$data->warranty_card_number;
                    })
                    ->addColumn('remaining_warranty', function ($data){
                        return $this->calcMonthsDifference($data->purchase_date, $data->expiry_date)['remaining_warranty'] .' Months';
                    })
                    ->addColumn('action', function ($data) {
                        return '
                            <a class="btn btn-sm btn-info" href="'.route('admin.productDetail', $data->id).'" title="Detail" data-id="'.$data->id.'">
                            <i class="bx bx-detail me-1"></i> Detail</a>&nbsp;
                            <button class="btn btn-sm btn-warning deleteRecord" title="Delete" data-id="'.$data->id.'"><i class="bx bx-trash me-1"></i> Delete</button>&nbsp;';


                    })->rawColumns(['image', 'is_extended', 'warranty_card_number', 'remaining_warranty', 'action'])->make(true);
            }
        } catch (\Exception $ex) {
            return redirect('dashboard')->with('error', $ex->getMessage());
        }
        return view('admin.user.products', compact('user'));

    }

    public function productDetail(Request $request, $id){
        $product = UserProduct::with('manufacturer', 'userProductImages')->findOrFail($id);
        return view('admin.user.product-detail', compact('product'));
    }

    public function destroyProduct(Request $request, $id){
        $product = UserProduct::find($id);
        if ($product != null){
            $prodImages = UserProductImage::where('user_product_id', $product->id)->get();
            foreach ($prodImages as $prodImage){
                $path = public_path(str_replace(url(), '', $prodImage->file_path));
                if (file_exists($path)){
                    unlink($path);
                }
                $prodImage->delete();
            }
            $product->delete();
            return true;
        }
        return false;
    }

    public function deleteUserData(Request $request){
        if ($request->method() == 'POST'){
            $validator = Validator::make($request->all(), [
                'email' => 'required|email',
                'password' => 'required'
            ]);
            if ($validator->fails()){
                return redirect()->back()->withErrors($validator->errors())->withInput();
            }
            $user = User::where('email', $request->input('email'))->first();
            if ($user != null){
                if (Hash::check($request->input('password'), $user->password)) {
                    DeleteAccountRequest::create([
                        'user_id' => $user->id
                    ]);
                    return redirect()->back()->with('success', 'Your request submitted to admin');
                }else{
                    return back()->withErrors(['password' => 'Invalid Password'])->withInput();
                }
            }else{
                return back()->withErrors(['password' => 'Invalid Email or Password'])->withInput();
            }
        }
        return view('delete-user-request');
    }
}
