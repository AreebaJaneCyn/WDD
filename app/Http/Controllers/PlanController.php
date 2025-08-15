<?php

namespace App\Http\Controllers;

use App\Models\Payment;
use App\Models\Plan;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;

class PlanController extends Controller
{
    private $stripe;
    public function __construct()
    {
        $this->stripe = new \Stripe\StripeClient(env('STRIPE_SECRET_KEY'));
    }

    public function create(Request $request){
        $plan = $this->stripe->plans->create([
            'amount' => $request->amount * 100,
            'currency' => 'usd',
            'interval' => $request->interval,
            'product' => env('STRIPE_PRODUCT_ID'),
            'trial_period_days' => $request->is_trial ? $request->trial_period_days : 0,
            'nickname' => $request->nickname,
            'metadata' => array(
                'title' => $request->name
            )
        ]);

        Log::info('Plan Created', array('data' => $plan));
        Plan::create([
            'stripe_plan_id' => $plan->id,
            'name' => $request->name,
            'price' => $request->amount,
            'interval' => $request->interval,
            'trial_period' => $request->trial_period_days ?? 0,
        ]);

        return $this->success($plan);
    }

    public function getAllPlans(){
        $subscriptionId = Auth::user()->subscription_id;
        //dd($subscriptionId);
        $plans = $this->stripe->plans->all([
            "product" => env('STRIPE_PRODUCT_ID'),
            "active" => true,
            //"order" => 'DESC'
        ]);
        //return $plans;
        $data = array();
        foreach ($plans->data as $key => $item){
            $isSelected = false;
            if ($subscriptionId == null && $key == 0){
                $isSelected = true;
            }

            $amount = $item->amount > 0 ? number_format($item->amount/100, 2, '.', '') : '0.00';
            $subTitle = $amount == 0 ? 'Start a 7-day free trial of the premium features.' : "$$amount/".ucwords($item->interval);

            if ($amount == 0 && Auth::user()->is_trial_availed == 1){
                continue;
            }else if(Auth::user()->is_trial_availed != 1 && $subscriptionId == null
                && ($item->interval == 'week' && $item->interval_count == 1 && $amount > 0)){
                continue;
            }

            $data[] = array(
                'id' => $item->id,
                'active' => $item->active,
                'amount' => $amount,
                'interval' => ucwords($item->interval),
                'title' => $item->nickname,
                'sub_title' => $subTitle,
                'trial_period' => $item->trial_period_days,
                'is_selected' => $isSelected
            );
        }
        //rsort($data);
        return $this->success($data);
    }
}
