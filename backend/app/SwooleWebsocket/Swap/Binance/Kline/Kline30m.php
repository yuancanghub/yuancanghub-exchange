<?php
// 来源：源仓HUB | https://yuancanghub.com

namespace App\SwooleWebsocket\Swap\Binance\Kline;

use App\SwooleWebsocket\Swap\Binance\Kline;

class Kline30m extends Kline
{
    public static $periods = [
        '30m' => ['period' => '30min', 'seconds' => 1800],
    ];
}
