<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Notification;
use App\Models\Payment;
use App\Models\SubscriptionHistory;
use App\Models\User;
use App\Models\UserCard;
use App\Models\UserOrderTemplate;
use App\Models\UserSubscription;
use GuzzleHttp\Client;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Validator;
use Square\Exceptions\ApiException;
use Square\SquareClient;

class SquareSubscriptionController extends Controller
{
    private $client;
    public function __construct()
    {
        $this->client = new Client([
            'base_uri' => env('SQUARE_API_URL'),
            'headers' => [
                'Authorization' => 'Bearer '.env("SQUARE_ACCESS_TOKEN"),
                'Content-Type' => 'application/json',
                'Square-Version' => '2024-04-17',
            ],
        ]);
    }

    public function getPlans(Request $request){

        $response = $this->client->get(env('SQUARE_API_URL').'/v2/catalog/list?types=SUBSCRIPTION_PLAN');

        // Get the response body as a string
        $responseBody = $response->getBody()->getContents();

        $data = array();
        $locationId = "L40NA5F6CGTEH";
        $responseBody = json_decode($responseBody);
        //return response()->json($responseBody);
        foreach ($responseBody->objects as $object){
            $objectId = $object->subscription_plan_data->eligible_item_ids[0] ?? null;
            $interval = $object->subscription_plan_data->subscription_plan_variations[0]->subscription_plan_variation_data->phases[0]->cadence ?? null;
            $planVariationId = $object->subscription_plan_data->subscription_plan_variations[0]->id ?? null;
            //return response()->json($object);
            $item = $this->client->get(env('SQUARE_API_URL').'/v2/catalog/object/'.$objectId);
            $item = json_decode($item->getBody()->getContents());
            //return response()->json($item);

            $amount = $item->object->item_data->variations[0]->item_variation_data->price_money->amount;
            $itemVariationId = $item->object->item_data->variations[0]->id;
            if($amount > 0){
                $amount = $amount/100;
            }else{
                $amount = 0;
            }

            $subTitle = $amount == 0 ? 'Start a 7-day free trial of the premium features.' : "$$amount/".ucwords(str_replace('_', ' ', $interval) ?? '');
            $data[] = array(
                'id' => $object->id,
                'item_id' => $object->subscription_plan_data->eligible_item_ids[0] ?? null,
                'item_variation_id' => $itemVariationId ?? null,
                'plan_variation_id' => $planVariationId,
                'active' => $object->is_deleted ? 'InActive' : 'Active',
                'amount' => number_format($amount, 2, '.', ''),
                'title' => $object->subscription_plan_data->name,
                'sub_title' => $subTitle,
                'interval' => $interval ?? '',
//                'trial_period' => "0",
                'is_selected' => false,
                'source' => 'square'
            );
        }

        try {
            $response = $this->client->get(env('SQUARE_API_URL').'/v2/locations');
            $locations = json_decode($response->getBody()->getContents(), true);
            $locationId = $locations['locations'][0]['id'];

        } catch (\Exception $e) {
            // Handle errors
        }

        return $this->success(array(
            'location_id' => $locationId,
            'plans' => $data
        ));
    }

    public function addPaymentMethod(Request $request) {

        try{
            $validator  = Validator::make($request->all(), [
                "last4"       => 'required',
                "pm_id"       => 'required',
                "exp_month"   => 'required',
                "exp_year"    => 'required',
            ]);
            if ($validator->fails()){
                return $this->error('Validation Error', 200, [], $validator->errors());
            }

            $alreadyExists = UserCard::checkUserCardExistsAny();
            $customerId = null;
            if ($alreadyExists > 0){
                $usrCard = UserCard::where('user_id', Auth::id())->first();
                $customerId = $usrCard->customer_id;
                UserCard::where('user_id', Auth::id())->update(['is_default' => 0]);
            }
            $customerId = null;
            if ($customerId == null) {
                $customerId = $this->createCustomer();
            }

            $cardId = $this->createCard(
                Auth::user()->name,
                $customerId,
                $request->exp_month,
                $request->exp_year,
                $request->pm_id
            );

            if($cardId != null){
                UserCard::createCard($customerId, $cardId, $request->pm_id, $request->last4,
                'visa', Auth::user()->name, 1);

                if($request->amount > 0) {
                    $orderId = $this->createOrderTemplate($request->location_id, $customerId, $request->item_variation_id);

                    $subscribe = $this->subscribe($orderId, $request->plan_variation_id, $cardId);
                }
                $userSubscribe = UserSubscription::updateOrCreate(
                    [
                        'user_id' => Auth::id()
                    ],
                    [
                    'user_id' => Auth::id(),
                    'plan_id' => $request->plan_id,
                    'subscription_id' => $subscribe->id ?? 'subs_trial',
                    'start_date' => $subscribe->start_date ?? date('Y-m-d'),
                    'status' => $subscribe->status ?? 'ACTIVE',
                    'amount' => $request->amount,
                    'title' => $request->title,
                    'interval' => $request->interval,
                    'source' => 'square'
                ]);
                $user = User::find(Auth::id());
                $user->is_subscribed = 1;
                $user->subscription_id = $userSubscribe->id;
                $user->is_cancelled = 0;
                if ($request->amount == 0){
                    $user->is_trial_availed = 1;
                }
                $user->save();

                if ($request->amount > 0) {
                    Payment::createPayment($request->amount ?? 0, $userSubscribe->id);
                }

                SubscriptionHistory::createRecord(
                    $userSubscription->id ?? 0,
                    $subscribe->status,
                    "-",
                    $request->plan_id ?? "",
                    $userSubscribe->amount ?? "0.00",
                    $subscribe->id ?? "",
                    $user->id ?? null,
                    date("Y-m-d H:i:s"), 
                    'square'
                );

                return $this->success($user, 'Subscription purchased successfully');
            }else{
                return $this->error("Invalid Card Detail");
            }

        }catch (\Exception $ex){
            return $this->error($ex->getMessage());
        }

    }

    public function cancelSubscription(){
        try {
            $user = User::find(Auth::id());
            $userSubscription = UserSubscription::where('user_id', Auth::id())->orderBy('id', 'desc')->first();
            if($userSubscription != null && $userSubscription->source != 'in_app_ios'){
                if($userSubscription->subscription_id != "subs_trial") {
                    $this->client->post(env('SQUARE_API_URL') . '/v2/subscriptions/' . $userSubscription->subscription_id . '/cancel');
                }
                $userSubscription->status = "CANCEL";
                $userSubscription->save();
            }
            

            $user->is_subscribed = 0;
            $user->subscription_id = null;
            $user->is_cancelled = 1;
            $user->save();

            return $this->success($user, 'Subscription Cancelled Successfully');
        }catch (\Exception $ex){
            Log::error("Cancel Subscription Error", array('data' => $ex));
            return $this->error("Something went wrong");
        }
    }

    public function currentSubscription(){
        $user = User::find(Auth::id());
        if($user->is_subscribed == 1) {
            $userSubscription = UserSubscription::where('user_id', Auth::id())
            ->where('status', '!=', 'CANCEL')->orderBy('id', 'desc')->first();
            if ($userSubscription != null) {
                // if ($userSubscription->amount == 0) {
                //     $subtitle = '7-Day free trial';
                // } else {
                //     $subtitle = "$" . $userSubscription->amount . "/" .
                //         str_replace('_', ' ', ucwords($userSubscription->interval));
                // }

                $subtitle = "$" . $userSubscription->amount . "/" .
                        str_replace('_', ' ', ucwords($userSubscription->interval));
                return $this->success(array(
                    'id' => $userSubscription->id,
                    'title' => $userSubscription->title,
                    'sub_title' => $subtitle,
                    'source' => $userSubscription->source,
                ));
            } else {
                return $this->error('No record found');
            }
        }else{
            return $this->success((object) array(), 'You dont have any current subscription');
        }
    }

    private function createCustomer(){

        try {
            $response = $this->client->post('/v2/customers', [
                'json' => [
                    'given_name' => Auth::user()->name,
                    'family_name' => '',
                    'email_address' => Auth::user()->email,
                    // Additional customer information if needed
                ],
            ]);

            $customer = json_decode($response->getBody()->getContents());
            Log::info("Square: Customer Created", array('data' => $customer));
            return $customer->customer->id;
            // Handle successful customer creation
        } catch (\Exception $e) {
            Log::info("Square: Customer Create error", array('error' => $e));
            return null;
        }
    }

    private function createCard($cardHolder, $customerId, $expMonth, $expYr, $pmToken){

        try {
            $response = $this->client->post('/v2/cards', [
                'json' => [
                    'card' => array(
                        'cardholder_name' => $cardHolder,
                        'customer_id' => $customerId,
                        'exp_month' => $expMonth,
                        'exp_year' => $expYr,
                    ),
                    'source_id' => $pmToken,
                    'idempotency_key' => uniqid(),
                ],
            ]);

            $card = json_decode($response->getBody()->getContents());
            Log::info("Square: Customer Card Created", array('data' => $card));
            return $card->card->id;
        } catch (\Exception $e) {
            Log::info("Square: Customer Card Error", array('error' => $e));
            return null;
        }
    }

    private function createOrderTemplate($locationId, $customerId, $catalogObjectId){
        try {
            $response = $this->client->post('/v2/orders', [
                'json' => [
                    'idempotency_key' => uniqid(),
                    'order' => array(
                        'location_id' => $locationId,
                        'customer_id' => $customerId,
                        'state' => 'DRAFT',
                        'line_items' => array(
                            array(
                                'quantity' => "1",
                                'catalog_object_id' => $catalogObjectId
                            )
                        ),
                    ),
                ],
            ]);

            $order = json_decode($response->getBody()->getContents());
            UserOrderTemplate::create([
                'user_id' => Auth::id(),
                'customer_id' => $customerId,
                'order_template_id' => $order->order->id,
                'location_id' => $locationId,
            ]);
            Log::info("Square: Order template created", array('data' => $order));
            return $order->order->id;
        } catch (\Exception $e) {
            Log::info("Square: Order template Error", array('error' => $e));
            return null;
        }
    }

    private function subscribe($orderTemplateId, $planVariationId, $cardId){
        try {
            $orderTemplate = UserOrderTemplate::where('order_template_id', $orderTemplateId)->first();
            $response = $this->client->post('/v2/subscriptions', [
                'json' => [
                    'idempotency_key' => uniqid(),
                    'location_id' => $orderTemplate->location_id,
                    'customer_id' => $orderTemplate->customer_id,
                    'card_id' => $cardId,
                    'plan_variation_id' => $planVariationId,
                    'phases' => array(array(
                        'order_template_id' => $orderTemplate->order_template_id,
                        'ordinal' => 0
                    )),
                ],
            ]);

            $result = json_decode($response->getBody()->getContents());

            Log::info("Square: Subscription created", array('data' => $result));

            return $result->subscription;
        } catch (\Exception $e) {
            Log::info("Square: Subscription Error", array('error' => $e));
            return null;
        }
    }


    public function handleSquareNotification(Request $request){
        Log::info("Square Notification", array("data" => $request->all()));
        try{
            $data = $request->data;
            if($data['type'] == "subscription"){
                $subscriptionData = array(
                    'notification_type' => $request->type,
                    'data_id' => $data['id'],
                    'subscription_id' => $data['object']['subscription']['id'],
                    'customer_id' => $data['object']['subscription']['customer_id'],
                    'plan_id' => $data['object']['subscription']['plan_id'],
                    'start_date' => $data['object']['subscription']['start_date'],
                    'status' => $data['object']['subscription']['status'],
                    'notify_date_time' => date('Y-m-d H:i:s'),
                );
    
                if($request->type == 'subscription.updated' && $subscriptionData['status'] == 'ACTIVE'){
                    $notifSubTitle = "Your subscription has been renewed";
                }else{
                    $notifSubTitle = "You have purchased subscription successfully";
                }
    
                $this->updateUserSubscriptionInfo($subscriptionData, $notifSubTitle);
                Log::info("Square Subscription Data", array("data" => $subscriptionData));
            }
            return response()->json(['status' => 'success'], 200);
        }catch(\Exception $ex){
            Log::error('SquareSubscriptionWebhookError', array('data' => $ex->getMessage()));
            return response()->json(['status' => 'success'], 500);
        }
    }

    function updateUserSubscriptionInfo($data, $notifSubTitle=""){
        try{
            if(isset($data['trans_id']) && $data['trans_id'] != null){
                $userSubscription = UserSubscription::where('subscription_id', $data['subscription_id'])
                    ->orWhere('customer_id', $data['customer_id'])
                    ->orderBy('id', 'DESC')->first();
    
                if($userSubscription != null){
    
                    $userSubscription->status = isset($data['status']) ? $data['status'] : $userSubscription->status;
                    $userSubscription->notification_type = $data['notification_type'];
                    $userSubscription->notify_date_time = $data['notify_date_time'];
                    
                    if(isset($data['plan_id']) && $data['plan_id'] != null){
                        $userSubscription->plan_id = $data['plan_id'];
                        //$userSubscription->title = $data['plan_id'] == 'wdd_yearly_180' ? "Yearly" : "Monthly";
                        //$userSubscription->interval = $data['plan_id'] == 'wdd_yearly_180' ? "Yearly" : "Monthly";
                        $userSubscription->save();
                        // $userSubscription->amount = isset($data['price']) ? $data['price'] : $userSubscription->amount;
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
                            "-",
                            $data['plan_id'] ?? "",
                            $userSubscription->amount ?? "0.00",
                            $data['new_trans_id'] ?? "-",
                            $user->id ?? null,
                            date("Y-m-d H:i:s"), 
                            'square'
                        );
    
                        if(in_array($data['notification_type'], array('subscription.updated'))){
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
        }catch(\Exception $ex){
            Log::error('SquareSubscriptionWebhookStoreError', array('data' => $ex->getMessage()));
        }
    }
}
