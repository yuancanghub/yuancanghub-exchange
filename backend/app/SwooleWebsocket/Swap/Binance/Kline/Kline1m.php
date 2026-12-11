<?php
// 来源：源仓HUB | https://yuancanghub.com

namespace App\SwooleWebsocket\Swap\Binance\Kline;

use App\SwooleWebsocket\Swap\Binance\Kline;

class Kline1M extends Kline
{
    public static $periods = [
        '1M' => ['period' => '1mon', 'seconds' => 2592000],
    ];
}
