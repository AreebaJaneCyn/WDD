<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\UserSubscription;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Validator;
use GuzzleHttp\Client;

class AuthController extends Controller
{
    public function login(Request $request){
        $validator = Validator::make($request->all(), [
            'email'    => 'required',
            'password' => 'required'
        ]);
        if ($validator->fails()){
            return $this->error('Validation Error', 200, [], $validator->errors());
        }

        $user = User::where('email', $request->email)->first();

        if ($user != null) {
            if (Hash::check($request->password, $user->password)) {

                Auth::login($user);

                if ($user->status == 1) {
                     $user->is_active = 1;
                     $user->save();
                     Auth::login($user);

                } else {
                    return $this->error("Your Account is In-Active");
                }

            } else {
                return $this->error("Invalid Credentials");
            }
        } else {
            return $this->error("Invalid Credentials");
        }

        $user->api_token =  auth()->user()->createToken('API Token')->plainTextToken;
        $user->save();
        return $this->success($user);
    }

    public function register(Request $request) {

        try {
            //code...
            $check_user = User::where('email', $request->email)->first();
            $validator = Validator::make($request->all(), [
                'name'  => 'required',
                'email'  => 'required',
                'password'  => 'required',

            ]);
            if ($validator->fails()){
                return $this->error('Validation Error', 200, [], $validator->errors());
            }
            if($check_user == null) {

                $digits   = 6;
                $otpToken =  rand(pow(10, $digits-1), pow(10, $digits)-1);
                //$otpToken =  1234;

                $user = User::create([
                    "role_id"   => 2,
                    "password"  => Hash::make($request->password),
                    "phone"     => $request->phone,
                    "email"     => $request->email,
                    "name"      => $request->name,
                    "otp"       => $otpToken,
                    "fcm_token" => $request->fcm_token ?? null,
                    "status"    => 1,
                    "profile_image"=> asset('images/avatar_placeholder.png'),
                ]);
                $token           = $user->createToken('API Token')->plainTextToken;
                $user->api_token = $token;
                $user->save();

                $messageBody = env('APP_NAME')."\nOTP token is:$otpToken";
                $this->sendMessageToClient($request->phone, $messageBody, $request->email);

                return $this->success($user);
            } else {
                return $this->error('Email address is already exist', 200);
            }
        } catch (\Exception $e) {
            return $this->error($e->getMessage());
        }

    }

    public function resendOtpToken(Request $request) {
        $validator = Validator::make($request->all(), [
            'api_token' => 'required'
        ]);
        if ($validator->fails()){
            return $this->error('Validation Error', 200, [], $validator->errors());
        }

        $user = User::where("api_token", $request->api_token)->first();
        if ($user != null) {
            $digits = 6;
            $otpToken = rand(pow(10, $digits - 1), pow(10, $digits) - 1);
            //$otpToken =  1234;
            $user->otp = $otpToken;
            $user->save();

            try {
                $messageBody = env('APP_NAME') . "\nOTP token is:$otpToken";
                $this->sendMessageToClient($user->phone, $messageBody, $user->email);
                return $this->success(array("otp" => $otpToken));
            } catch (\Exception $ex) {
                return $this->error($ex->getMessage());
            }
        }else{
            return $this->error('Invalid User');
        }
    }

    public function verifyToken(Request $request) {
        $validator = Validator::make($request->all(), [
            'otp_token' => 'required',
            'api_token' => 'required'
        ]);
        if ($validator->fails()){
            return $this->error('Validation Error', 200, [], $validator->errors());
        }
        if ($request->has('otp_token')) {
            $user = User::where("api_token", $request->api_token)->first();
            if (isset($user->otp) && $user->otp == $request->otp_token) {
                $user->api_token = $user->createToken('API Token')->plainTextToken;
                $user->status    = 1;
                $user->save();
                // Auth::login($user);
                return $this->success($user, 'Token Verified Successfully.');
            } else {
                return $this->error('Invalid OTP Token',200);
            }
        } else {
            return $this->error('OTP Token Required', 200);
        }
    }

    public function setPassword(Request $request) {
        $validator = Validator::make($request->all(), [
            'api_token'        => 'required',
            'password'         => 'required',
            'confirm_password' => 'required'
        ]);
        if ($validator->fails()){
            return $this->error('Validation Error', 200, [], $validator->errors());
        }

        $user            = User::where("api_token", $request->api_token)->first();
        $user->api_token = $user->createToken('API Token')->plainTextToken;
        $user->password  = Hash::make($request->password);
        $user->save();
        Auth::login($user);
        return $this->success($user, 'Password Set Successfully.');
    }

    public function updateFcmToken(Request $request){
        $validator = Validator::make($request->all(), [
            'fcm_token' => 'required'
        ]);
        if ($validator->fails()){
            return $this->error('Validation Error', 200, [], $validator->errors());
        }
        $user = Auth::user();
        $user->fcm_token = $request->fcm_token;
        $user->save();
        return $this->success($user, 'FCM Token Updated Successfully.');
    }

    public function logout(Request $request) {
        $user = User::find(Auth::id());
        $user->is_active = 0;
        $user->save();

        Auth::user()->tokens()->delete();

        return response()->json([
            'status'  => true,
            'message' => 'Successfully logged out'
        ]);
    }

    public function forgotPassword(Request $request) {
        $validator = Validator::make($request->all(), [
            'email' => 'required',
        ]);
        if ($validator->fails()){
            return $this->error('Validation Error', 429, [], $validator->errors());
        }

        $user = User::where('email', $request->email)->first();
        if ($user != null){

            $digits          = 6;
            $otpToken        = rand(pow(10, $digits-1), pow(10, $digits)-1);
            //$otpToken        = 1234;
            $user->api_token = $user->createToken('API Token')->plainTextToken;
            $user->otp       = (string)$otpToken;
            $user->save();
            try {
                $messageBody = env('APP_NAME')."\nOTP token is:$otpToken";
                $this->sendMessageToClient($user->phone, $messageBody, $user->email);

            } catch (\Exception $ex){
                return $this->error($ex->getMessage());
            }

            // $data = array('otp' => $user->otp, 'token' => $user->api_token);
            return $this->success(array('api_token' => $user->api_token), 'OTP has been sent on your email.');
        }else{
            return $this->error('Your email is not registered. Please signup', 200);
        }
    }

    public function resetPassword(Request $request) {
        $validator = Validator::make($request->all(), [
            'password' => 'required|min:6|confirmed',

        ]);
        if ($validator->fails()){
            return $this->error('Validation Error', 200, [], $validator->errors());
        }
        $user = Auth::user();
        $user->password = Hash::make($request->password);
        $user->save();
        return $this->success([], 'Password Updated Successfully');

    }

    public function changePassword(Request $request) {
        $validator = Validator::make($request->all(),[
            "old_password" => "required",
            "password"     => "required|min:6|confirmed",
        ]);
        if ($validator->fails()){
            return $this->error('Validation Error', 200, [], $validator->errors());
        }

        $user = Auth::user();

        if(Hash::check($request->old_password, $user->password)) {

            $user->password = Hash::make($request->password);
            $user->save();

            return $this->success([], 'Password Updated Successfully');

        } else {
            return $this->error("Current Password not matched");
        }
    }

    public function unauthenticatedUser() {
        return $this->error('Unauthorized', 401);
    }

    public function updateNotificationStatus(Request $request){
        $user = User::find(Auth::id());
        $user->is_notify = $request->val;
        $user->save();

        return $this->success($user, "Status Updated Successfully");
    }

    public function updateProfile(Request $request){
        User::where('id', Auth::id())->update([
            'name' => $request->name,
        ]);
        return $this->success((object)array(), "Profile Updated Successfully");
    }

    public function deleteAccount(){

        $userId = Auth::id();
        $user = User::where('id', $userId)->first();
        try{
            $client = new Client([
                'base_uri' => env('SQUARE_API_URL'),
                'headers' => [
                    'Authorization' => 'Bearer '.env("SQUARE_ACCESS_TOKEN"),
                    'Content-Type' => 'application/json',
                    'Square-Version' => '2024-04-17',
                ],
            ]);

            $userSubscription = UserSubscription::where('user_id', Auth::id())->orderBy('id', 'desc')->first();
            if($userSubscription != null){
                if($userSubscription->subscription_id != "subs_trial" && $userSubscription->source != 'in_app_ios') {
                    $client->post(env('SQUARE_API_URL') . '/v2/subscriptions/' . $userSubscription->subscription_id . '/cancel');
                }
                $userSubscription->status = "CANCEL";
                $userSubscription->save();
            }

            $user->is_subscribed = 0;
            $user->subscription_id = null;
            $user->is_cancelled = 1;
            $user->save();
        }catch (\Exception $ex){
            Log::error("Cancel Subscription Error on Delete Account", array('data' => $ex));
        }
        $user->delete();
        return $this->success((object)array(), "Account Deleted Successfully");
    }
}
