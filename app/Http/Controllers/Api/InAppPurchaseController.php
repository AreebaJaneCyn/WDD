<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Notification;
use App\Models\Payment;
use App\Models\SubscriptionHistory;
use App\Models\User;
use App\Models\UserSubscription;
use Exception;
use Firebase\JWT\JWT;
use Firebase\JWT\Key;
use GuzzleHttp\Client;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Lcobucci\JWT\JwtFacade;

class InAppPurchaseController extends Controller
{
    public function subscribe(Request $request){
        $user = User::find(Auth::id());
        $msg = "Subscription purchased Successfully";
        $orgTransId = $request->subscribe_id;
        try{
            if($request->receipt_data != null){
                $receiptData = $this->getReceiptDataFromServer($request->receipt_data);
                if ($receiptData['status'] == 0) {
                    $orgTransId = $receiptData['pending_renewal_info'][0]['original_transaction_id'];
                    // if(isset($orgTransId) && $userSubscribe->new_trans_id == $orgTransId){
                    //     $userSubscribe->subscription_id = $orgTransId;
                    //     $userSubscribe->save();

                    //     Log::info("Subscription TransactionId updated", array(
                    //         'purchaseID' => $request->subscribe_id,
                    //         'transID' => $orgTransId
                    //     ));
                    // }
                }
            }
        }catch(Exception $ex){
            Log::error("Unable to update subscriptionID", $ex->getMessage());
        }
        

        if($request->is_restore == 1 || $request->is_restore == true){
            $canRestore = UserSubscription::where(function($q) use($orgTransId){
                return $q->where('subscription_id', $orgTransId)
                ->orWhere('new_trans_id', $orgTransId);
            })->where('status', 'ACTIVE')
            ->first();
            
            Log::info("Restoring data...", array('data' => $canRestore));
            if($canRestore != null){
                $msg = "Subscription restored Successfully";
            }else{
                $msg = "We cannot find anythig to restore. Please note, only the active subscription can be restored.";
                return $this->error($msg);
            }
            
        }

        $data = [
            'user_id' => Auth::id(),
            'plan_id' => $request->plan_id,
            'subscription_id' => $request->subscribe_id ?? $orgTransId ?? 'subs_trial',
            'start_date' => date('Y-m-d'),
            'status' => strtoupper($request->status) ?? 'ACTIVE',
            'amount' => $request->amount,
            'title' => $request->title,
            'interval' => $request->interval,
            'source' => 'in_app_ios'
        ];
        
        
        $userSubscribe = UserSubscription::where('user_id', Auth::id())->first();
            

        if($userSubscribe != null){
            $userSubscribe->user_id = Auth::id();
            $userSubscribe->plan_id = $request->plan_id;
            $userSubscribe->subscription_id = $request->subscribe_id ?? "";
            $userSubscribe->start_date = date('Y-m-d');
            $userSubscribe->status = strtoupper($request->status) ?? 'ACTIVE';
            $userSubscribe->amount = $request->amount;
            $userSubscribe->title = $request->title;
            $userSubscribe->interval = $request->interval;
            $userSubscribe->source = 'in_app_ios';
            $userSubscribe->save();
            
            Log::info("Subscribe updated", array('data' => $userSubscribe));
        }else{
            $userSubscribe = UserSubscription::create($data);
            if ($request->amount > 0) {
                Payment::createPayment($request->amount ?? 0, $userSubscribe->id);
            }
            Log::info("Subscribe created", array('data' => $userSubscribe));
        }

        $user->is_subscribed = 1;
        $user->subscription_id = $userSubscribe->id;
        $user->is_cancelled = 0;
        $user->save();

        /*
        try{
            if($request->receipt_data != null){
                $receiptData = $this->getReceiptDataFromServer($request->receipt_data);
                if ($receiptData['status'] == 0) {
                    $orgTransId = $receiptData['pending_renewal_info'][0]['original_transaction_id'];
                    if(isset($orgTransId) && $userSubscribe->new_trans_id == $orgTransId){
                        $userSubscribe->subscription_id = $orgTransId;
                        $userSubscribe->save();

                        Log::info("Subscription TransactionId updated", array(
                            'purchaseID' => $request->subscribe_id,
                            'transID' => $orgTransId
                        ));
                    }
                }
            }
        }catch(Exception $ex){
            Log::error("Unable to update subscriptionID", $ex->getMessage());
        }*/

        return $this->success($user, $msg);
    }


    public function verifyReceipt(Request $request){
        $client = new Client();
        $sharedSecret = "66d629652ae4497081d48f0ff2aada18";
        $receiptData = $request->receipt_data;
        $prodUrl = "https://buy.itunes.apple.com/verifyReceipt";
        $sbUrl = "https://sandbox.itunes.apple.com/verifyReceipt";

        $response = $client->post(
            env('APP_ENV') == 'production' ? $prodUrl : $sbUrl, 
            [
                'json' => [
                    'receipt-data' => $receiptData,
                    'password' => $sharedSecret,
                    // "exclude-old-transactions" => false
                ]
            ]
        );
        $body = json_decode($response->getBody(), true);
        
        //dd($body);
        if ($body['status'] == 0) {
            $orgTransId = $body['pending_renewal_info'][0]['original_transaction_id'];
        
            $isRestorable = false;
            if($request->is_restoreable){
                $isRestorable = $this->checkCurrentUserSubscription();
            }

            if($orgTransId){
                $originalUser = $this->checkUserByReciptId($orgTransId);
            }

            return $this->success(array(
                'status' => true,
                'transaction_id' => $orgTransId ?? null,
                'original_user' => $originalUser ?? null,
                'is_restorable' => $isRestorable
            ));
        } else {
            return $this->error("Receipt is invalid", array(
                'status' => false
            ));
        }
    }

    public function getReceiptDataFromServer($receipt_data){
        $client = new Client();
        $sharedSecret = "66d629652ae4497081d48f0ff2aada18";
        $receiptData = $receipt_data;
        $prodUrl = "https://buy.itunes.apple.com/verifyReceipt";
        $sbUrl = "https://sandbox.itunes.apple.com/verifyReceipt";

        $response = $client->post(
            env('APP_ENV') == 'production' ? $prodUrl : $sbUrl, 
            [
                'json' => [
                    'receipt-data' => $receiptData,
                    'password' => $sharedSecret,
                    // "exclude-old-transactions" => false
                ]
            ]
        );
        $body = json_decode($response->getBody(), true);

        return $body;
    }

    public function checkUserByReciptId($transId){
        $userSubscription = UserSubscription::with('user')->where('subscription_id', $transId)
                ->orderBy('id', 'DESC')->first();
        if($userSubscription != null){
            return $userSubscription->user;
        }else{
            return null;
        }
    }

    public function checkCurrentUserSubscription(){
        if(Auth::user()->is_subscribed == 1){
            $subscription = UserSubscription::where('user_id', Auth::user()->subscription_id)
            ->where('status', '!=', 'CANCEL')->orderBy('id', 'desc')->first();
            if($subscription != null){
                return false;
            }
        }else{
            return true;
        }
    }

    public function handleAppStoreNotification(Request $request){
        $signedPayload = $request->signedPayload;
        
        Log::info('In app Notification got', (array)$signedPayload);
        
        $appPublishableKey = "-----BEGIN PRIVATE KEY-----\nMIGTAgEAMBMGByqGSM49AgEGCCqGSM49AwEHBHkwdwIBAQQgVfLPwA7fwwtcceftswp+BuaAQdaJN2wzhKP99o4QBq+gCgYIKoZIzj0DAQehRANCAAQ7TxbOP0Ff6swULGpe2y3tKeov/1m6FyB9mcxYJe2+KWWlN6e30tBI1ugdaxK0aMyHE0EMzSktH2QSencUfD4W\n-----END PRIVATE KEY-----";

        //Decode the JWT header to get the 'kid'
        $header = JWT::jsonDecode(JWT::urlsafeB64Decode(explode('.', $signedPayload)[0]));
        Log::info('In app Notification Headers', (array)$header);
        
        // Convert x5c certificate to PEM format
        $pemCert = $this->convertX5CToPEM($header->x5c[0]);

        // Extract the public key from the PEM certificate
        $appPublishableKey = openssl_pkey_get_public($pemCert);

        // // Fetch Apple's public keys (JWKS)
        // $jwks = Http::get('https://appleid.apple.com/auth/keys')->json();

        // // Find the key with the matching 'kid'
        // $appPublishableKey = null;
        // foreach ($jwks['keys'] as $key) {
        //     if ($key['kid'] === $kid) {
        //         $appPublishableKey = $this->convertJWKToPEM($key);
        //         break;
        //     }
        // }

        if (!$appPublishableKey) {
            Log::info('Public key not found');
            // Handle error: Key not found
            return response()->json(['status' => 'error', 'message' => 'Public key not found'], 400);
        }

        try{
            // Decode and verify the JWT
            $decodedPayload = JWT::decode($signedPayload, new Key($appPublishableKey, 'ES256'));
            Log::info('Decoded App Store Notification:', (array)$decodedPayload);
            
            $notificationType = $decodedPayload->notificationType;
            $data = $decodedPayload->data;
            Log::info('Decoded App Store Notification Data:', (array)$data);

            $originalTransactionId = null;
            $transactionId = null;
            $notifSubTitle = null;
            $productId = null;
            $expiryDate = null;
            $purchaseDate = null;
            $price = null;

            if(isset($data->signedTransactionInfo)){
                $signedTransactionInfo = $data->signedTransactionInfo; // replace with actual value
                $decodedTransactionInfo = $this->decodeSignedInfo($signedTransactionInfo);

                Log::info("Transaction Info", $decodedTransactionInfo);
                $productId = $decodedTransactionInfo['productId'] ?? null;
                $expiryDate = $decodedTransactionInfo['expiresDate'] ?? null;
                $purchaseDate = $decodedTransactionInfo['purchaseDate'] ?? null;
                $price = $decodedTransactionInfo['price'] ?? null;
                if(isset($decodedTransactionInfo['currency']) && $decodedTransactionInfo['currency'] == 'PKR'){
                    $price = $price/1000;
                }
                
                // Now you can access `originalTransactionId` or `transactionId`
                $transactionId = $decodedTransactionInfo['transactionId'] ?? null;
                $originalTransactionId = $decodedTransactionInfo['originalTransactionId'] ?? null;

                Log::info("Transaction Ids:", array('transactionId' => $transactionId,  'originalTransactionId' => $originalTransactionId));
            }

            $dataToStore = array(
                'trans_id' => $originalTransactionId,
                'new_trans_id' => $transactionId,
                'notification_type' => $notificationType,
                'notification_sub_type' => isset($decodedPayload->subtype) ? $decodedPayload->subtype : null,
                'apple_id' => $data->appAppleId ?? null,
                'notify_date_time' => date('Y-m-d H:i:s'),
                'product_id' => $productId,
                'expiry_date' => $expiryDate,
                'purchase_date' => $purchaseDate,
                'price' => $price,
                'status' => 'ACTIVE'
            );

            // Handle different notification types
            switch ($notificationType) {
                case 'DID_RENEW':
                    // Handle subscription renewal
                    $dataToStore['status'] = 'ACTIVE';
                    $notifSubTitle = "Your subscription has been renewed";
                    break;
                case 'SUBSCRIBED': 
                    $dataToStore['status'] = 'ACTIVE';
                    $notifSubTitle = "You have purchased subscription successfully";
                    break;   
                case 'DID_CHANGE_RENEWAL_STATUS':
                    // Handle subscription renewal
                    if(isset($decodedPayload->subtype) && $decodedPayload->subtype == 'AUTO_RENEW_DISABLED'){
                        $dataToStore['is_auto_renew'] = 0;
                        $notifSubTitle = "You have disabled auto-renew subscriptions";
                    }else{
                        $dataToStore['is_auto_renew'] = 1;
                        $notifSubTitle = "You have enabled auto-renew subscriptions";
                    }
                    break;
                case 'EXPIRED':
                    // Handle subscription cancel
                    $dataToStore['status'] = 'CANCEL';
                    $notifSubTitle = "You subscription has been cancelled";
                    break;
                // Add other cases as needed
            }

            if($originalTransactionId != null){
                Log::info('Updating user info..', $dataToStore);
                $this->updateUserSubscriptionInfo($dataToStore, $notifSubTitle);
            }
            
            
            Log::info('------------------||||||||-------------------------------');
            
            // Return a success response to Apple
            return response()->json(['status' => 'success'], 200);

        }catch(Exception $ex){
            Log::error('Failed to verify App Store Notification: ' . $ex->getMessage());
            return response()->json(['status' => 'error', 'message' => $ex->getMessage()], 400);
        }

    }
    
    // Convert x5c certificate to PEM format
    private function convertX5CToPEM($x5c)
    {
        return "-----BEGIN CERTIFICATE-----\n" . chunk_split($x5c, 64, "\n") . "-----END CERTIFICATE-----\n";
    }
    
    function decodeSignedInfo($signedInfo) {
        $parts = explode('.', $signedInfo);
        $payload = $parts[1];
        return json_decode(base64_decode($payload), true);
    }

    function updateUserSubscriptionInfo($data, $notifSubTitle=""){
        if(isset($data['trans_id']) && $data['trans_id'] != null){
            $userSubscription = UserSubscription::where('subscription_id', $data['trans_id'])
                ->orWhere('apple_id', $data['apple_id'])
                ->orWhere('new_trans_id', $data['trans_id'])
                ->orderBy('id', 'DESC')->first();
            if($userSubscription != null){

                $userSubscription->status = isset($data['status']) ? $data['status'] : $userSubscription->status;
                $userSubscription->new_trans_id = $data['new_trans_id'];
                $userSubscription->notification_type = $data['notification_type'];
                $userSubscription->notification_sub_type = $data['notification_sub_type'];
                $userSubscription->apple_id = $data['apple_id'];
                $userSubscription->notify_date_time = $data['notify_date_time'];
                $userSubscription->is_auto_renew = isset($data['is_auto_renew']) ? $data['is_auto_renew'] : $userSubscription->is_auto_renew;
                
                if(isset($data['product_id']) && $data['product_id'] != null){
                    $userSubscription->plan_id = $data['product_id'];
                    $userSubscription->title = $data['product_id'] == 'wdd_yearly_180' ? "Yearly" : "Monthly";
                    $userSubscription->interval = $data['product_id'] == 'wdd_yearly_180' ? "Yearly" : "Monthly";
                    $userSubscription->save();
                    $userSubscription->amount = isset($data['price']) ? $data['price'] : $userSubscription->amount;
                }
                if(isset($data['expiry_date']) && $data['expiry_date'] != null){
                    $userSubscription->expired_at = date('Y-m-d H:i:s', $data['expiry_date']);
                }
                
                $userSubscription->save();

                $user = User::find($userSubscription->user_id);

                if(isset($data['notification_sub_type']) && $data['notification_sub_type'] != null){
                    SubscriptionHistory::createRecord(
                        $userSubscription->id ?? 0,
                        $data['notification_type'],
                        $data['notification_sub_type'],
                        $data['product_id'] ?? "",
                        $userSubscription->amount ?? "0.00",
                        $data['new_trans_id'] ?? "",
                        $user->id ?? null,
                        isset($data['purchase_date']) && $data['purchase_date'] != null
                            ? date("Y-m-d H:i:s", $data['purchase_date']) 
                            : date("Y-m-d H:i:s"), 
                        'in_app_ios'
                    );

                    if(in_array($data['notification_sub_type'], array('RESUBSCRIBE', 'UPGRADE'))){
                        Payment::createPayment($userSubscription->amount, $userSubscription->id, $userId ?? 0);
                    }
                }

                if($user != null){
                    if($data['status'] == 'CANCEL'){
                        $user->is_subscribed = 0;
                        $user->subscription_id = null;
                        $user->is_cancelled = 1;
                        $user->save();
                    }else{
                        $user->is_subscribed = 1;
                        $user->subscription_id = $userSubscription->id;
                        $user->is_cancelled = 0;
                        $user->save();
                    }
                    Log::info("Sending and Storing Notification for subscription: $userSubscription->id");

                    $title = "Subscription";
                    $subtitle = $notifSubTitle;
                    
                    Notification::store($user->id, $title, $subtitle);
        
                    if($user->is_notify == 1 && $user->fcm_token != null){
                        $fcmToken = $user->fcm_token;
                        Log::info("Sending notification to : ".$fcmToken, array(
                            'title' => $title, 
                            'content' => $subtitle,
                            'clickAction', "SUBSCRIPTION_STATUS",
                        ));
                        $this->sendPushNotification($title, $subtitle, "SUBSCRIPTION_STATUS", null, array($fcmToken));
                    }
                }

                Log::info('Subscription info updated against subscription Id...'.$userSubscription->id);
            }else{
                Log::info('User dont have any perior subscription');
            }
        }
    }

    private function convertJWKToPEM($jwk)
    {
        $modulus = $this->urlsafeB64Decode($jwk['n']);
        $exponent = $this->urlsafeB64Decode($jwk['e']);

        $modulus = pack('Ca*a*', 2, $this->encodeLength(strlen($modulus)), $modulus);
        $exponent = pack('Ca*a*', 2, $this->encodeLength(strlen($exponent)), $exponent);

        $publicKey = pack(
            'Ca*a*a*',
            48,
            $this->encodeLength(strlen($modulus) + strlen($exponent)),
            $modulus,
            $exponent
        );

        return "-----BEGIN PUBLIC KEY-----\n" .
            chunk_split(base64_encode($publicKey), 64, "\n") .
            "-----END PUBLIC KEY-----\n";
    }

    // Decode a URL-safe base64 string
    private function urlsafeB64Decode($input)
    {
        $remainder = strlen($input) % 4;
        if ($remainder) {
            $padlen = 4 - $remainder;
            $input .= str_repeat('=', $padlen);
        }
        return base64_decode(strtr($input, '-_', '+/'));
    }

    // Encode the length of the data
    private function encodeLength($length)
    {
        if ($length <= 0x7f) {
            return chr($length);
        } else {
            $len = '';
            while ($length > 0) {
                $len = chr($length & 0xff) . $len;
                $length >>= 8;
            }
            return chr(0x80 | strlen($len)) . $len;
        }
    }
}
