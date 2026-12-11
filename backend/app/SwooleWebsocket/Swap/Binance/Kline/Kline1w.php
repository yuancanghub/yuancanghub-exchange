<?php
// 来源：源仓HUB | https://yuancanghub.com

namespace App\SwooleWebsocket\Swap\Binance\Kline;

use App\SwooleWebsocket\Swap\Binance\Kline;

class Kline1w extends Kline
{
    public static $periods = [
        '1w' => ['period' => '1week', 'seconds' => 604800],
    ];
}
