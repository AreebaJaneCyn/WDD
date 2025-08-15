<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddColumnsInUserSubscriptionsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('user_subscriptions', function (Blueprint $table) {
            $table->string('new_trans_id')->nullable()->after('subscription_id');
            $table->string('notification_type')->nullable()->after('status');
            $table->string('notification_sub_type')->nullable()->after('notification_type');
            $table->string('apple_id')->nullable()->after('source');
            $table->tinyInteger('is_auto_renew')->default(1)->after('apple_id');
            $table->string('notify_date_time')->nullable()->after('is_auto_renew');

        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('user_subscriptions', function (Blueprint $table) {
            $table->dropColumn(array(
                'new_trans_id',
                'notification_type',
                'notification_sub_type',
                'apple_id',
                'is_auto_renew',
                'notify_date_time'
            ));
        });
    }
}
