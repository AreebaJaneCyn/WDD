<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateItemWarrantyHistoriesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('item_warranty_histories', function (Blueprint $table) {
            $table->id();
            $table->bigInteger('user_product_id');
            $table->bigInteger('manufacturer_id');
            $table->string('expiry_date');
            $table->string('new_expiry_date')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('item_warranty_histories');
    }
}
