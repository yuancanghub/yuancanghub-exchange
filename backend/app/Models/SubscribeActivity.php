<?php
// 来源：源仓HUB | https://yuancanghub.com

namespace App\Models;


use Illuminate\Database\Eloquent\Model;

class SubscribeActivity extends Model
{
    protected $table = 'subscribe_activity';
    protected $guarded = [];

    protected $casts = [
        'params' => 'array'
    ];
}
