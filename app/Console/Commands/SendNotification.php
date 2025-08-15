<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;
use App\Traits\GeneralHelperTrait;
use App\Models\UserProduct;
use App\Models\Notification;

class SendNotification extends Command
{
    use GeneralHelperTrait;
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'notification:cron';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Command description';

    /**
     * Create a new command instance.
     *
     * @return void
     */
    public function __construct()
    {
        parent::__construct();
    }

    /**
     * Execute the console command.
     *
     * @return int
     */
    public function handle()
    {
        Log::info("Cron strated");
        try{
            $endDate = date('Y-m-d', strtotime("+2 days"));
            
            $data = UserProduct::with('user')->whereDate('expiry_date', '>=', date('Y-m-d'))
            ->whereDate('expiry_date', '<=', $endDate)->get();
    
            Log::info("Fetched and Itrating Data");
            foreach($data as $datum){
                Log::info("Sending and Storing Notification for product id: $datum->id");

                $title = "Warranty Expire";
                $subtitle = $datum->name ." is going to expire";
                
                Notification::store($datum->user_id, $title, $subtitle);
    
                if($datum->user != null && $datum->user->is_notify == 1 && $datum->user->fcm_token != null){
                    $fcmToken = $datum->user->fcm_token;
                    Log::info("Sending notification to : ".$fcmToken, array(
                        'title' => $title, 
                        'content' => $subtitle,
                        'clickAction', "New_MESSAGE",
                    ));
                    $this->sendPushNotification($title, $subtitle, "New_MESSAGE", null, array($fcmToken));
                }
            }    
        }catch(\Exception $ex){
            Log::error("Error occurred in cron", 
                array('exception' => $ex->getMessage(). " - ".$ex->getLine())
            );
        }
        return 0;
    }
}
