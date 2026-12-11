<?php
// 来源：源仓HUB | https://yuancanghub.com

namespace App\SwooleWebsocket\Spot\Binance\Kline;

use App\SwooleWebsocket\Spot\Binance\Kline;

class Kline30m extends Kline
{
    public static $periods = [
        '30m' => ['period' => '30min', 'seconds' => 1800],
    ];
}
