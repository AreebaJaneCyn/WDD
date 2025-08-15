<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Payment;
use App\Models\Plan;
use App\Models\User;
use App\Models\UserCard;
use App\Models\UserSubscription;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;

class SubscriptionController extends Controller
{
    private $stripe;
    public function __construct()
    {
        $this->stripe = new \Stripe\StripeClient(env('STRIPE_SECRET_KEY'));
    }

    public function subscribe(Request $request){
        $userCard = UserCard::where('user_id', Auth::id())->orderBy('id', 'desc')->first();
        $plan = Plan::where('stripe_plan_id', $request->plan_id)->first();

        $subscribe = $this->stripe->subscriptions->create([
            'customer' => $userCard->customer_id,
            'items' => [['price' => $request->plan_id]],
        ]);
        Log::info('subscribe', array('data' => $subscribe));

        $userSubscribe = UserSubscription::create([
            'user_id' => Auth::id(),
            'plan_id' => $request->plan_id,
            'subscription_id' => $subscribe->id,
        ]);
        $user = User::find(Auth::id());
        $user->is_subscribed = 1;
        $user->subscription_id = $userSubscribe->id;
        if ($plan->trial_period > 0){
            $user->is_trial_availed = 1;
        }
        $user->save();

        Payment::createPayment($plan->amount ?? 0, $userSubscribe->id);

        return $this->success($user, 'Subscription purchased successfully');
    }

    public function cancelSubscription(){
        try {
            $user = User::find(Auth::id());
            $userSubscription = UserSubscription::where('user_id', Auth::id())->orderBy('id', 'desc')->first();
            if($userSubscription != null){
                $this->stripe->subscriptions->cancel($userSubscription->subscription_id, []);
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
            $userSubscription = UserSubscription::where('user_id', Auth::id())->orderBy('id', 'desc')->first();
            if ($userSubscription != null) {
                if ($userSubscription->plan->amount == 0) {
                    $subtitle = '7-Day free trial';
                } else {
                    $subtitle = "$" . $userSubscription->plan->amount . "/" . ucwords($userSubscription->plan->interval);
                }
                return $this->success(array(
                    'id' => $userSubscription->plan->id,
                    'title' => $userSubscription->plan->name,
                    'sub_title' => $subtitle,
                    'source' => $userSubscription->source ?? ""

                ));
            } else {
                return $this->error('No record found');
            }
        }else{
            return $this->success((object) array(), 'You dont have any current subscription');
        }
    }
}
