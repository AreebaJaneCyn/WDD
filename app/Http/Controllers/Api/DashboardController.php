<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Manufacturer;
use App\Models\User;
use App\Models\UserProduct;
use App\Models\Notification;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class DashboardController extends Controller
{
    public function index(Request $request){
        $search = $request->search;
        $userData = User::with(['userProducts'=> function($q) use($search){
            if($search != null && $search != "") {
                $q->where('name', 'LIKE', '%' . $search . '%');
            }}, 'userProducts.userProductImages', 'userProducts.manufacturer']);

        $userData = $userData->find(Auth::id());

        $expiredProducts = array();
        $activeProducts = array();
        foreach ($userData->userProducts as $product){
            $purchaseDate = date('d M, Y', strtotime($product->purchase_date));
            $expiryDate = date('d M, Y', strtotime($product->expiry_date));
            $remainingWarrantyParams = $this->calcMonthsDifference($product->purchase_date, $product->expiry_date);
            $prodData = array(
                'id' => $product->id,
                'name' => $product->name,
                'purchase_date' => $purchaseDate,
                'expiry_date' => $expiryDate,
                'image' => count($product->userProductImages) && isset($product->userProductImages[0])
                    ? $product->userProductImages[0]->file_path
                    : asset('images/placeholder.png'),
                'remaining_warranty' => $remainingWarrantyParams['remaining_warranty'],
                'remaining_warranty_type' => $remainingWarrantyParams['remaining_warranty_type'],
                'progress' => $this->calculateProgressValue($product->purchase_date, $product->expiry_date),
                'manufacturer' => $product->manufacturer->name ?? "",
                'is_affiliated' => $product->manufacturer->is_affiliated ?? 0,
                'is_extended' => $product->is_extended ?? 0,
            );
            if ($product->is_expired == 1 || $remainingWarrantyParams['remaining_warranty'] == 0){
                $expiredProducts[] = $prodData;
            }else{
                $activeProducts[] = $prodData;
            }

        }
        $totalProducts = $userData->userProducts != null ? count($userData->userProducts) : 0;
        if($search != null && $search != ""){
            $totalProducts = UserProduct::where('user_id', Auth::id())->count();
        }
        return $this->success(array(
            'user_id' => $userData->id,
            'has_notifications' => User::hasNotifications(),
            'name' => $userData->name,
            'profile_image' => $userData->profile_image,
            'count_product' => $userData->userProducts != null ? count($userData->userProducts) : 0,
            'total_products' => $totalProducts,
            'active_products' => $activeProducts,
            'expired_products' => $expiredProducts,
            'is_subscribed' => $userData->is_subscribed,
        ));
    }

    public function profile(){

    }

    public function editProfile(Request $request){
        $user = User::find(Auth::id());
        $user->name = $request->name;
        if (trim($user->email) != trim($request->email)){
            $checkEmail = User::where('email', $request->email)->count();
            if ($checkEmail > 0){
                return $this->error('Email already exists');
            }
            $user->email = $request->email;
        }

        $image = $request->has('image') ? $request->file('image') : null;
        if ($image != null){
            $filepath = $this->uploadFile($image, 'uploads/users/');
            if ($filepath != null) {
                $user->profile_image = $filepath;
                $user->save();
            }
        }

        $user->save();

        return $this->success($user, 'Profile Updated Successfully');
    }

    public function getConstants(Request $request){
        $manufacturers = Manufacturer::select('id', 'name', 'is_affiliated')->orderBy('name', 'asc')->get();
        return $this->success(array(
            'manufacturers' => $manufacturers
        ));
    }

    public function notifications(){
        $data = Notification::where('receiver_id', Auth::id())->orderBy('id', 'desc')->limit(20)->get();
        return $this->success($data);
    }
}
