<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\UserCard;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Config;
use Illuminate\Support\Str;
use Stripe\Stripe;
use Illuminate\Support\Facades\Validator;


class CardController extends Controller
{

    private $stripe;
    public function __construct()
    {
        $this->stripe = new \Stripe\StripeClient(env('STRIPE_SECRET_KEY'));
    }


    public function add(Request $request) {

        try{
            $validator  = Validator::make($request->all(), [
                "card_holder" => 'required',
                "last4"       => 'required',
                "token"       => 'required',
            ]);
            if ($validator->fails()){
                return $this->error('Validation Error', 200, [], $validator->errors());
            }

            $alreadyExists = UserCard::checkUserCardExistsAny();
            if ($alreadyExists > 0){
                UserCard::where('user_id', Auth::id())->update(['is_default' => 0]);
            }

            $customer = $this->stripe->customers->create([
                'name'        => $request->card_holder,
                'email'       => Auth::user()->email,
                'description' => Auth::user()->name.' card'
            ]);

            $customerStripeId = $customer["id"];


            $stripeCard = $this->stripe->paymentMethods->attach(
                $request->token,
                ['customer' => $customerStripeId]
            );

//            $isDefault = UserCard::checkUserCardExistsAny();
//            if ($isDefault == 0){
                $this->stripe->customers->update(
                    $customerStripeId,
                    [
                        'invoice_settings' => [
                            'default_payment_method' => $request->token,
                        ],
                    ]
                );
            //}
            UserCard::createCard($customerStripeId, $stripeCard['id'], $request->last4,
                'visa', $request->card_holder, 1);

            return $this->success('Card added successfully');
        }catch (\Exception $ex){
            return $this->error($ex->getMessage());
        }

    }


    public function retrieveCard(Request $request){
        $cardId = $request->id;
        $userCard = UserCard::find($cardId);
        if ($userCard != null) {
            try {
                $cardDetail = $this->stripe->customers->retrieveSource($userCard->customer_id, $userCard->card_id);

                return $this->success(array(
                    'name' => $cardDetail->name,
                    'last4' => $cardDetail->last4,
                    'exp_month' => $cardDetail->exp_month,
                    'exp_year' => $cardDetail->exp_year,
                    'brand' => $cardDetail->brand,
                ));

            } catch (\Exception $ex) {
                return $this->error($ex->getMessage());
            }
        }
        return $this->error('Record not found');
    }

    public function retrieveCards(Request $request){
        $userCard = UserCard::where('user_id', Auth::id())->first();
        if ($userCard != null) {
            try {
                $data = array();
                $cards = $this->stripe->customers->allPaymentMethods($userCard->customer_id);
                $defaultPay = $this->stripe->customers->retrieve($userCard->customer_id)->invoice_settings->default_payment_method ?? null;
                foreach ($cards as $cardDetail){
                    if($defaultPay == null){
                        $defaultPay = $cardDetail->id;
                    }
                    $data[] = array(
                        'payment_method_id' => $cardDetail->id,
                        'name' => $cardDetail->billing_details->name,
                        'last4' => $cardDetail->card->last4,
                        'exp_month' => $cardDetail->card->exp_month,
                        'exp_year' => $cardDetail->card->exp_year,
                        'is_default' => $defaultPay == $cardDetail->id,
                        'brand' => ucwords($cardDetail->card->brand),
                        'image' => Config::get('constants.payment_method_images.'.$cardDetail->card->brand) ?? asset('images/placeholder.png')
                    );
                }

                return $this->success($data);

            } catch (\Exception $ex) {
                return $this->error($ex->getMessage());
            }
        }
        return $this->error('Record not found');
    }
}
