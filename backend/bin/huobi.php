<?php

use App\Models\ContractPair;
use App\Models\InsideTradePair;
use GatewayWorker\Lib\Gateway;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Str;
use Workerman\Timer;
use Workerman\Worker;

require __DIR__ . '/../vendor/autoload.php';

$app = require_once __DIR__ . '/../bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

Worker::$pidFile = base_path('storage/framework/workerman/huobi.pid');
Worker::$logFile = base_path('storage/logs/workerman-huobi.log');

$argv[0] = __FILE__;

Gateway::$registerAddress = '127.0.0.1:1236';

$spotBase = 'https://api.huobi.pro';
$swapBase = 'https://api.hbdm.com';
$periods = ['1min', '5min', '15min', '30min', '60min', '1day', '1week', '1mon'];

function huobiGet($url)
{
    $ch = curl_init($url);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_TIMEOUT => 10,
        CURLOPT_CONNECTTIMEOUT => 5,
        CURLOPT_SSL_VERIFYPEER => false,
        CURLOPT_SSL_VERIFYHOST => 0,
    ]);
    $proxy = env('HUOBI_PROXY');
    if (!blank($proxy)) {
        curl_setopt($ch, CURLOPT_PROXY, $proxy);
    }
    $body = curl_exec($ch);
    curl_close($ch);
    if (blank($body)) {
        return null;
    }
    $json = json_decode($body, true);
    return is_array($json) ? $json : null;
}

function marketSymbols()
{
    return InsideTradePair::query()
        ->where(['status' => 1, 'is_market' => 1])
        ->pluck('symbol')
        ->map(function ($symbol) {
            return strtolower($symbol);
        })
        ->toArray();
}

function swapPairs()
{
    return ContractPair::query()
        ->where('status', 1)
        ->get(['symbol', 'type'])
        ->map(function ($row) {
            return [
                'symbol' => $row->symbol . '/' . $row->type,
                'code' => $row->symbol . '-' . $row->type,
            ];
        })
        ->toArray();
}

function increaseStr($increase)
{
    $flag = $increase >= 0 ? '+' : '';
    return $increase == 0 ? '+0.00%' : $flag . round($increase * 100, 2) . '%';
}

function huobiLog($message)
{
    @file_put_contents(
        base_path('storage/logs/huobi-error.log'),
        date('Y-m-d H:i:s') . ' ' . $message . PHP_EOL,
        FILE_APPEND
    );
}

function updateTickers($baseUrl)
{
    $symbols = marketSymbols();
    if (empty($symbols)) {
        return;
    }
    $json = huobiGet($baseUrl . '/market/tickers');
    if (blank($json) || ($json['status'] ?? '') !== 'ok') {
        huobiLog('tickers 拉取失败');
        return;
    }
    $tickers = [];
    foreach ($json['data'] as $item) {
        $tickers[$item['symbol']] = $item;
    }
    foreach ($symbols as $symbol) {
        if (!isset($tickers[$symbol])) {
            continue;
        }
        $ticker = $tickers[$symbol];
        $open = (float)$ticker['open'];
        $close = (float)$ticker['close'];
        $increase = $open != 0 ? round(($close - $open) / $open, 4) : 0;
        $ts = (int)(microtime(true) * 1000);

        $bookKey = 'market:' . $symbol . '_newPriceBook';
        $book = Cache::store('redis')->get($bookKey);
        if (!is_array($book)) {
            $book = [];
        }
        $prices = [];
        foreach (array_slice($book, -10) as $row) {
            $prices[] = $row['price'];
        }

        Cache::store('redis')->put('market:' . $symbol . '_detail', [
            'id' => $ts,
            'count' => $ticker['count'],
            'open' => $ticker['open'],
            'close' => $ticker['close'],
            'low' => $ticker['low'],
            'high' => $ticker['high'],
            'vol' => $ticker['vol'],
            'amount' => $ticker['amount'],
            'increase' => $increase,
            'increaseStr' => increaseStr($increase),
            'ts' => $ts,
            'prices' => $prices,
        ]);

        $newPrice = [
            'id' => Str::uuid()->toString(),
            'ts' => $ts,
            'tradeId' => Str::uuid()->toString(),
            'amount' => $ticker['amount'],
            'price' => $ticker['close'],
            'direction' => mt_rand(0, 1) == 0 ? 'buy' : 'sell',
            'increase' => $increase,
            'increaseStr' => increaseStr($increase),
        ];
        Cache::store('redis')->put('market:' . $symbol . '_newPrice', $newPrice);

        $book[] = $newPrice;
        if (count($book) > 200) {
            $book = array_slice($book, -200);
        }
        Cache::store('redis')->put($bookKey, $book);

        Gateway::sendToGroup('newPrice_' . $symbol, json_encode([
            'code' => 0,
            'msg' => 'success',
            'data' => $newPrice,
            'sub' => 'newPrice_' . $symbol,
        ]));
        Gateway::sendToGroup('tradeList_' . $symbol, json_encode([
            'code' => 0,
            'msg' => 'success',
            'type' => 'dynamic',
            'data' => $newPrice,
            'sub' => 'tradeList_' . $symbol,
        ]));
    }
}

function updateSwap($baseUrl)
{
    foreach (swapPairs() as $pair) {
        $symbol = $pair['symbol'];
        $json = huobiGet($baseUrl . '/linear-swap-ex/market/detail/merged?contract_code=' . $pair['code']);
        if (blank($json) || ($json['status'] ?? '') !== 'ok' || empty($json['tick'])) {
            continue;
        }
        $tick = $json['tick'];
        $open = (float)$tick['open'];
        $close = (float)$tick['close'];
        $increase = $open != 0 ? round(($close - $open) / $open, 4) : 0;

        $bookKey = 'swap:tradeList_' . $symbol;
        $book = Cache::store('redis')->get($bookKey);
        if (!is_array($book)) {
            $book = [];
        }

        $short = str_before($symbol, '/');
        $detail = [
            'id' => (int)$tick['id'],
            'ts' => (int)$tick['ts'],
            'open' => $tick['open'],
            'close' => $tick['close'],
            'high' => $tick['high'],
            'low' => $tick['low'],
            'amount' => $tick['amount'],
            'vol' => $tick['vol'],
            'count' => $tick['count'],
            'price' => $tick['close'],
            'increase' => $increase,
            'increaseStr' => increaseStr($increase),
            'prices' => array_slice(array_column($book, 'price'), -10),
        ];
        Cache::store('redis')->put('swap:' . $symbol . '_detail', $detail);
        Cache::store('redis')->put('swap:' . $short . '_detail', $detail);

        $depth = huobiGet($baseUrl . '/linear-swap-ex/market/depth?contract_code=' . $pair['code'] . '&type=step0');
        if (!blank($depth) && ($depth['status'] ?? '') === 'ok' && !empty($depth['tick'])) {
            $bids = [];
            foreach (array_slice($depth['tick']['bids'], 0, 20) as $row) {
                $bids[] = ['id' => Str::uuid()->toString(), 'amount' => $row[1], 'price' => $row[0]];
            }
            $asks = [];
            foreach (array_slice($depth['tick']['asks'], 0, 20) as $row) {
                $asks[] = ['id' => Str::uuid()->toString(), 'amount' => $row[1], 'price' => $row[0]];
            }
            Cache::store('redis')->put('swap:' . $symbol . '_depth_buy', $bids);
            Cache::store('redis')->put('swap:' . $symbol . '_depth_sell', $asks);
            Cache::store('redis')->put('swap:' . $short . '_depth_buy', $bids);
            Cache::store('redis')->put('swap:' . $short . '_depth_sell', $asks);
        }

        $newPrice = [
            'id' => Str::uuid()->toString(),
            'ts' => (int)$tick['ts'],
            'tradeId' => Str::uuid()->toString(),
            'amount' => $tick['amount'],
            'price' => $tick['close'],
            'direction' => mt_rand(0, 1) == 0 ? 'buy' : 'sell',
            'increase' => $increase,
            'increaseStr' => increaseStr($increase),
        ];
        $book[] = $newPrice;
        if (count($book) > 200) {
            $book = array_slice($book, -200);
        }
        Cache::store('redis')->put($bookKey, $book);
        Cache::store('redis')->put('swap:tradeList_' . $short, $book);

        $group = 'swapTradeList_' . $symbol;
        Gateway::sendToGroup($group, json_encode([
            'code' => 0,
            'msg' => 'success',
            'type' => 'dynamic',
            'data' => $newPrice,
            'sub' => $group,
        ]));
    }
}

function updateKlineForSymbol($baseUrl, $symbol, $periods)
{
    foreach ($periods as $period) {
        $json = huobiGet($baseUrl . '/market/history/kline?symbol=' . $symbol . '&period=' . $period . '&size=200');
        if (blank($json) || ($json['status'] ?? '') !== 'ok' || empty($json['data'])) {
            continue;
        }
        $book = [];
        foreach (array_reverse($json['data']) as $kline) {
            $book[] = [
                'id' => (int)$kline['id'],
                'amount' => $kline['amount'],
                'count' => $kline['count'],
                'open' => $kline['open'],
                'close' => $kline['close'],
                'low' => $kline['low'],
                'high' => $kline['high'],
                'vol' => $kline['vol'],
                'price' => $kline['close'],
            ];
        }
        Cache::store('redis')->put('market:' . $symbol . '_kline_book_' . $period, $book);
        $last = end($book);
        Cache::store('redis')->put('market:' . $symbol . '_kline_' . $period, $last);

        $group = 'Kline_' . $symbol . '_' . $period;
        Gateway::sendToGroup($group, json_encode([
            'code' => 0,
            'msg' => 'success',
            'type' => 'dynamic',
            'data' => $last,
            'sub' => $group,
        ]));
    }
}

function updateSwapKlineForPair($baseUrl, $pair, $periods)
{
    $symbol = $pair['symbol'];
    foreach ($periods as $period) {
        $json = huobiGet($baseUrl . '/linear-swap-ex/market/history/kline?contract_code=' . $pair['code'] . '&period=' . $period . '&size=200');
        if (blank($json) || ($json['status'] ?? '') !== 'ok' || empty($json['data'])) {
            continue;
        }
        $book = [];
        foreach (array_reverse($json['data']) as $kline) {
            $book[] = [
                'id' => (int)$kline['id'],
                'amount' => $kline['amount'],
                'count' => $kline['count'],
                'open' => $kline['open'],
                'close' => $kline['close'],
                'low' => $kline['low'],
                'high' => $kline['high'],
                'vol' => $kline['vol'],
                'price' => $kline['close'],
            ];
        }
        Cache::store('redis')->put('swap:' . $symbol . '_kline_book_' . $period, $book);
        $last = end($book);
        Cache::store('redis')->put('swap:' . $symbol . '_kline_' . $period, $last);

        $group = 'swapKline_' . $symbol . '_' . $period;
        Gateway::sendToGroup($group, json_encode([
            'code' => 0,
            'msg' => 'success',
            'type' => 'dynamic',
            'data' => $last,
            'sub' => $group,
        ]));
    }
}

$worker = new Worker('text://127.0.0.1:9600');
$worker->name = 'huobiMarket';

$worker->onWorkerStart = function () use ($spotBase, $swapBase, $periods) {
    Timer::add(2, function () use ($spotBase, $swapBase) {
        try {
            updateTickers($spotBase);
        } catch (\Throwable $e) {
            huobiLog('tickers 异常: ' . $e->getMessage());
        }
        try {
            updateSwap($swapBase);
        } catch (\Throwable $e) {
            huobiLog('swap 异常: ' . $e->getMessage());
        }
    });

    $spotIndex = 0;
    Timer::add(5, function () use (&$spotIndex, $spotBase, $periods) {
        try {
            $symbols = marketSymbols();
            if (empty($symbols)) {
                return;
            }
            $symbol = $symbols[$spotIndex % count($symbols)];
            $spotIndex++;
            updateKlineForSymbol($spotBase, $symbol, $periods);
        } catch (\Throwable $e) {
            huobiLog('spot kline 异常: ' . $e->getMessage());
        }
    });

    $swapIndex = 0;
    Timer::add(5, function () use (&$swapIndex, $swapBase, $periods) {
        try {
            $pairs = swapPairs();
            if (empty($pairs)) {
                return;
            }
            $pair = $pairs[$swapIndex % count($pairs)];
            $swapIndex++;
            updateSwapKlineForPair($swapBase, $pair, $periods);
        } catch (\Throwable $e) {
            huobiLog('swap kline 异常: ' . $e->getMessage());
        }
    });
};

Worker::runAll();
