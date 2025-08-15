<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Manufacturer;
use App\Models\Setting;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;
use App\Models\Payment;
use App\Models\TripRequest;
use App\Models\Service;
use App\Models\PaymentHistory;
use App\Models\Notification;

class AdminController extends Controller
{
    public function dashboard(){
        $users = User::where('role_id', 2)->count();
        $subscribers = User::where('role_id', 2)->where('is_subscribed', 1)->count();
        $cancelledSubscriptions = User::where('role_id', 2)->where('is_cancelled', 1)->count();
        $manufacturers = Manufacturer::count();
        $revenue = Payment::sum('amount');

        return view('admin.dashboard',
            compact('users', 'manufacturers', 'subscribers', 'cancelledSubscriptions', 'revenue')
        );
    }

    public function login(Request $request) {
        if ($request->method() == 'POST'){
            $validator = Validator::make($request->all(), [
                'email' => 'required|email',
                'password' => 'required'
            ]);
            if ($validator->fails()){
                return redirect()->back()->withErrors($validator->errors())->withInput();
            }
            $user = User::where('email', $request->input('email'))->first();
            if ($user != null && $user->role_id == 1){
                if (Hash::check($request->input('password'), $user->password)) {
                    Auth::login($user);
                    return redirect(route('admin.dashboard'));
                }else{
                    return back()->withErrors(['password' => 'Invalid Email or Password']);
                }
            }else{
                return back()->withErrors(['password' => 'Invalid Email or Password']);
            }
        }
        return view('admin.login');
    }

    public function setting(Request $request) {

        $content = Setting::firstOrFail();
        if ($request->method() == 'POST') {

            $content->title             = $request->input('title') ?? '';
            $content->email             = $request->input('email');
            $content->phone             = $request->input('phone');
            $content->address           = $request->input('address');
            $content->facebook          = $request->input('facebook');
            $content->twitter           = $request->input('twitter');
            $content->instagram         = $request->input('instagram');
            $content->commission        = $request->input('commission');
            $content->penalty_minutes   = $request->input('penalty_minutes') ?? 4;
            $content->penalty_percent   = $request->input('penalty_percent') ?? 0;
            $content->stripe_api_key    = $request->input('stripe_api_key');
            $content->stripe_secret_key = $request->input('stripe_secret_key');
            $content->paypal_api_key    = $request->input('paypal_api_key');
            $content->paypal_secret_key = $request->input('paypal_secret_key');

            if ($request->has('logo')) {

                $dir      = "uploads/setting/";
                $file     = $request->file('logo');
                $fileName = time().'-setting.'.$file->getClientOriginalExtension();
                $file->move($dir, $fileName);
                $content->logo = $dir.$fileName;
            }
            $content->save();

            return redirect()->back()->with('success', 'Site Setting Updated Successfully');
        }
        return view('admin.setting', compact('content'));
    }

    public function changePassword()
    {
        return view('admin.change-password');
    }

    public function updateAdminPassword(Request $request)
    {
        $id = Auth::user()->id;

        $this->validate($request, [
            'current_password' => 'required',
            'password' => 'required|min:8|confirmed',
        ]);

        if (Hash::check($request->current_password, Auth::User()->password)) {
            $content = User::find($id);
            $content->password = Hash::make($request->password);
            $content->save();
            return redirect()->back()->with('success', 'Password Update Successfully.');
        }else{
            return back()->withErrors(['current_password' => 'Your current Password not recognized']);
        }

    }

    public function updateToken(Request $request){
        try{
            $request->user()->update(['fcm_token'=>$request->token]);
            return response()->json([
                'success'=>true
            ]);
        }catch(\Exception $e){
            report($e);
            return response()->json([
                'success'=>false
            ],500);
        }
    }

    public function testNotification(Request $request){
        $resp = $this->sendPushNotification('WDD Notify', 'WDD testing', 'New_MESSAGE',
            array(
                'action' => 'you received a message',
                'body' => "message from user",
                'author' => "Alex",
                'image' => 'image',
                'dateCreated' => date('Y-m-d H:i:s')
            ), [$request->fcmToken]);
        return $resp;
    }

}
