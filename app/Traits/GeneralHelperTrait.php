<?php

namespace App\Traits;

use App\Models\User;
use App\Notifications\SendPushNotification;
use Illuminate\Http\Exceptions\HttpResponseException;
use Illuminate\Support\Facades\Date;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Notification;
use Illuminate\Support\Facades\Validator;
use Exception;
//use Twilio\Rest\Client;


trait GeneralHelperTrait
{
    protected function sendMessageToClient($receiverNumber, $message, $email=null){
        /*try {
            $account_sid  = env('TWILIO_ACCOUNT_SID');
            $auth_token   = env('TWILIO_AUTH_TOKEN');
            $twilio_number = env('TWILIO_PHONE_NUMBER');

            $client = new Client($account_sid, $auth_token);
            $client->messages->create($receiverNumber, [
                'from' => $twilio_number,
                'body' => $message]);

            return array('success'=> true, 'message' => 'Message Sent Successfully');

        } catch (Exception $e) {
            return array('success'=> false, 'error' => $e->getMessage());
        }*/

        try{
            $mailData = array(
                'to' => $email,
                'text' => $message
            );

            Mail::send('emails.send-otp', $mailData, function ($message) use($mailData){
                $message->to($mailData['to'])->subject("OTP Token");
            });
            return array('success'=> true, 'message' => 'Message Sent Successfully');
        }catch (Exception $e){
            Log::error('Error while sending OTP', array('error' => $e->getMessage()));
            return array('success'=> false, 'error' => $e->getMessage());
        }
    }


    protected function sendPushNotification($title, $message, $clickAction=null, $additionalData=null,
                                            $fcmTokens=array(), $userIds=array()){
        try {
            if (empty($fcmTokens) && !empty($userIds)){
                $fcmTokens = User::whereIn('id', $userIds)->whereNotNull('fcm_token')
                    ->where('is_notify', 1)->pluck('fcm_token')->toArray();
            }else if(empty($fcmTokens) && empty($userIds)){
                $fcmTokens = User::whereNotNull('fcm_token')->where('is_notify', 1)
                    ->pluck('fcm_token')->toArray();
            }

            if (!empty($fcmTokens)){
                Notification::send(null, new SendPushNotification($title, $message, $clickAction, $fcmTokens, $additionalData));

                return array('success'=> true, 'message' => 'Notification Sent Successfully');
            }else{
                return array('success'=> false, 'message' => 'Firebase tokens not found');
            }

        }catch (Exception $ex){
            return array('success'=> false, 'error' => $ex->getMessage());
        }
    }

    protected function uploadBase64File($fileData, $path="uploads/products/", $key=0){
        try {
            $dataInfo = explode(';', $fileData);
            $dataInfoType = explode('/', $dataInfo[0]);
            $ext = $dataInfoType[1];
            $requestFile = explode(',', $fileData);
            $base64Data = $requestFile[1];

            // Decode the base64 data into binary data
            $imageData = base64_decode($base64Data);

            $filename = time().$key . '.'.$ext;
            $filePath = public_path($path . $filename);

            // Save the image to the specified file path
            File::put($filePath, $imageData);

            return asset($path.$filename);
        }catch (Exception $ex){
            Log::error('File Upload Error', array('error' => $ex->getMessage()." Line#".$ex->getLine()));
            return "";
        }
    }

    protected function uploadFile($file, $path="uploads/manufacturer/"){
        try {
            $fileName = time().'-'.$file->getClientOriginalName();
            $file->move(public_path($path), $fileName);
            return asset($path.$fileName);
        }catch (Exception $exception){
            Log::error("Error occurred while image upload", array('exception' => $exception->getMessage()." -- ".$exception->getLine()));
        }
        return  null;
    }

    protected function validateRequest($request, $rules){
        $validator = Validator::make($request->all(), $rules);
        if ($validator->fails()){
            return array(
                'status' => false,
                'errors' => $validator->errors()
            );
        }
        return array(
          'status' => true,
          'errors' => array()
        );
    }

    protected function calcMonthsDifference($date1, $date2){
        $date_1 = date_create($date1);
        $date_2 = date_create($date2);
        $currentDate = date_create(date('Y-m-d'));
        $interval = date_diff($date_1, $date_2);
        $diff = $interval->y * 12 + $interval->m;
        if($interval->d >= 15){
            $diff = $diff + 1;
        }

        $diffFromCurrent = date_diff($currentDate, $date_2);//dd($diffFromCurrent);
        if ($diffFromCurrent->invert == 1){
            return array(
                'remaining_warranty' => 0,
                'remaining_warranty_type' => 'Days'
            );
        }
        if($diffFromCurrent->d >= 15){
            $diffFromCurrent->m = $diffFromCurrent->m + 1;
        }

        if($diffFromCurrent->y > 0){
            $diffFromCurrent->m = 12 * $diffFromCurrent->y;
        }

        $difference = 0;
        $type = 'Months';
        if($diffFromCurrent->m > 0){
            $difference = $diffFromCurrent->m;
        }else if($diffFromCurrent->d > 0){
            $difference = $diffFromCurrent->d;
            $type = 'Days';
        }


        return array(
           'remaining_warranty' => max($difference, 0),
           'remaining_warranty_type' => $type
        );
    }

    protected function calculateProgressValue($purchaseDate, $expiryDate){
        $totalMonths = $this->calculateTotalMonths($purchaseDate, $expiryDate);
        $monthDifference = $this->calcMonthsDifference($purchaseDate, $expiryDate);
        $remainingMonths = $monthDifference['remaining_warranty_type'] == 'Days' ? 0 : $monthDifference['remaining_warranty'];

        $progress = ($remainingMonths/$totalMonths) * 100;
        return round(100 - $progress);
    }

    protected function calculateTotalMonths($purchaseDate, $expiryDate){
        $date_1 = date_create($purchaseDate);
        $date_2 = date_create($expiryDate);
        $interval = date_diff($date_1, $date_2);

        $diff = $interval->y * 12 + $interval->m;
        if($interval->d >= 15){
            $diff = $diff + 1;
        }

        return $diff > 0 ? $diff : 1;
    }
}
