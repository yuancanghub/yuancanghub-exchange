<?php
// 来源：源仓HUB | https://yuancanghub.com

namespace App\SwooleWebsocket\Swap\Binance\Kline;

use App\SwooleWebsocket\Swap\Binance\Kline;

class Kline4h extends Kline
{
    public static $periods = [
        '4h' => ['period' => '4hour', 'seconds' => 14400],
    ];
}
