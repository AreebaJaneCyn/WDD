<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ItemWarrantyHistory;
use App\Models\UserProduct;
use App\Models\UserProductImage;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;

class ProductController extends Controller
{
    public function addProduct(Request $request){
        Log::info("Add Item Request", array("data" => $request->all()));
        if(Auth::user()->is_subscribed != 1){
            $countProducts = UserProduct::where('user_id', Auth::id())->count();
            if($countProducts >= 2){
                return $this->error("You have to subscribe to add more products");
            }
        }

        $product = UserProduct::create([
            'user_id' => Auth::id(),
            'manufacturer_id' => $request->manufacturer_id > 0 ? $request->manufacturer_id : 1,
            'name' => $request->name,
            'purchase_date' => $request->purchase_date,
            'expiry_date' => $request->expiry_date,
            'warranty_card_number' => $request->card_number,
            'model_number' => $request->model_number,
            'serial_number' => $request->serial_number,
            'store_purchased' => $request->store_purchased,
            'description' => $request->description,
            'qr_description' => $request->qr_description,
            'is_expired' => 0,
        ]);

        $itemImage = $request->has('item_image') ? $request->file('item_image') : null;
        if ($itemImage != null){
            $filepath = $this->uploadFile($itemImage, 'uploads/products/');
            if ($filepath != null) {
                UserProductImage::create([
                    'user_product_id' => $product->id,
                    'file_path' => $filepath
                ]);
            }
        }

        $images = $request->has('images') ? $request->file('images') : [];
        if (!empty($images)){

            foreach ($images as $key => $image){
                $filepath = $this->uploadFile($image, 'uploads/products/', $key+1);
                if ($filepath != null) {
                    UserProductImage::create([
                        'user_product_id' => $product->id,
                        'file_path' => $filepath
                    ]);
                }
            }
        }

        return $this->success((object) array(), 'Product Added Successfully');
    }

    public function productDetail(Request $request){
        $product = UserProduct::with('manufacturer')
            ->find($request->id);
        $productImages = UserProductImage::where('user_product_id', $request->id)->get();
        if ($product != null){
            $orgPurchaseDate = $product->purchase_date;
            $orgExpiryDate = $product->expiry_date;
            $remainingWarranty = $this->calcMonthsDifference($product->purchase_date, $product->expiry_date);
            $product['remaining_warranty'] = $remainingWarranty['remaining_warranty'];
            $product['remaining_warranty_type'] = $remainingWarranty['remaining_warranty_type'];
            $product['progress'] = $this->calculateProgressValue($product->purchase_date, $product->expiry_date);
            $purchaseDate = date('d M, Y', strtotime($product->purchase_date));
            $expiryDate = date('d M, Y', strtotime($product->expiry_date));
            $product['purchase_date'] = $purchaseDate;
            $product['expiry_date'] = $expiryDate;
            $product['is_extended'] = $product->is_extended;
            $product['org_purchase_date'] = $orgPurchaseDate;
            $product['org_expired_date'] = $orgExpiryDate;
            if(count($productImages) == 0){
                $product['user_product_images'] = array(
                    array(
                        'id' => 1,
                        'user_product_id' => $product->id,
                        'file_path' => asset('images/placeholder.png')
                    )
                );
            }else{
                $product['user_product_images'] = $productImages;
            }

            if ($product->is_expired == 1 || $remainingWarranty == 0){
                $product['manufacturer']['web_url'] = env('EXPIRED_ITEM_URL');
            }
            return $this->success($product);
        }
        return $this->error('Record not found');
    }

    public function editProduct(Request $request, $id){
        $product = UserProduct::with('userProductImages')->find($id);
        try{
            if ($product != null){
                $expiryDate = $product->expiry_date;
                if($request->is_extended == true){
                    ItemWarrantyHistory::extendWarranty($product->id, $product->manufacturer_id, $expiryDate, $request->expiry_date);
                    $product->is_extended = 1;
                    $expiryDate = $request->expiry_date;
                }

                $product->name = $request->name;
                $product->manufacturer_id = $request->manufacturer_id > 0 ? $request->manufacturer_id : 1;
                $product->purchase_date = $request->purchase_date;
                $product->expiry_date = $expiryDate;
                $product->warranty_card_number = $request->card_number;
                $product->model_number = $request->model_number;
                $product->serial_number = $request->serial_number;
                $product->store_purchased = $request->store_purchased;
                $product->description = $request->description;
                $product->save();


                $itemImage = $request->has('item_image') ? $request->file('item_image') : null;
                if ($itemImage != null){
                    $filepath = $this->uploadBase64File($itemImage, 'uploads/products/');
                    if ($filepath != null) {
                        if(!empty($product->userProductImages)){
                            $itemImg = UserProductImage::where('user_product_id', $product->id)->first();
                            $itemImg->file_path = $filepath;
                            $itemImg->save();
                        }else {
                            UserProductImage::Create([
                                'user_product_id' => $product->id,
                                'file_path' => $filepath
                            ]);
                        }
                    }
                }

                $images = $request->has('images') ? $request->file('images') : [];
                if (!empty($images)){

                    foreach ($images as $key => $image){
                        $filepath = $this->uploadBase64File($image, 'uploads/products/', $key+1);
                        if ($filepath != null) {
                            UserProductImage::create([
                                'user_product_id' => $product->id,
                                'file_path' => $filepath
                            ]);
                        }
                    }
                }

                return $this->success($product);
            }
            return $this->error("Record not found");
        }catch (\Exception $ex){
            Log::error("Error while updating product", array('ex' => $ex));
            return $this->error("Something went wrong");
        }
    }

    public function deleteProduct(Request $request, $id){
        $product = UserProduct::find($id);
        if($product){
            $product->delete();
            return $this->success([], "Product deleted successfully");
        }
        return $this->error("Record not found");
    }
}

