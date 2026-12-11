<?php

use GatewayWorker\BusinessWorker;
use GatewayWorker\Gateway;
use GatewayWorker\Register;
use Workerman\Worker;

require __DIR__ . '/../vendor/autoload.php';

$app = require_once __DIR__ . '/../bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

$service = isset($argv[1]) ? $argv[1] : '';
$role = isset($argv[2]) ? $argv[2] : '';

$configs = [
    'option' => [
        'gatewayPort' => 2346,
        'registerPort' => 1236,
        'startPort' => 2300,
        'pingData' => '{"type":"ping"}',
    ],
    'swap' => [
        'gatewayPort' => 2348,
        'registerPort' => 1238,
        'startPort' => 2308,
        'pingData' => '{"cmd":"ping"}',
    ],
];

if (!isset($configs[$service]) || !in_array($role, ['register', 'gateway', 'business'], true)) {
    exit("用法: php bin/ws.php {option|swap} {register|gateway|business}\n");
}

$cfg = $configs[$service];

Worker::$pidFile = base_path("storage/framework/workerman/{$service}_{$role}.pid");
Worker::$logFile = base_path("storage/logs/workerman-{$service}-{$role}.log");

$argv[0] = __FILE__;

if ($role === 'register') {
    new Register("text://0.0.0.0:{$cfg['registerPort']}");
} elseif ($role === 'gateway') {
    $context = [
        'ssl' => [
            'local_cert' => env('SSL_CERT'),
            'local_pk' => env('SSL_PK'),
            'verify_peer' => false,
        ],
    ];
    $gateway = new Gateway("websocket://0.0.0.0:{$cfg['gatewayPort']}", $context);
    if (!empty(env('SSL_CERT')) && !empty(env('SSL_PK'))) {
        $gateway->transport = 'ssl';
    }
    $gateway->name = "{$service}Gateway";
    $gateway->count = 1;
    $gateway->lanIp = '127.0.0.1';
    $gateway->startPort = $cfg['startPort'];
    $gateway->pingInterval = 30;
    $gateway->pingNotResponseLimit = 1;
    $gateway->pingData = $cfg['pingData'];
    $gateway->registerAddress = "127.0.0.1:{$cfg['registerPort']}";
} else {
    $worker = new BusinessWorker();
    $worker->name = "{$service}BusinessWorker";
    $worker->count = 1;
    $worker->registerAddress = "127.0.0.1:{$cfg['registerPort']}";
    $worker->eventHandler = config("workerman.{$service}.eventHandler");
}

Worker::runAll();
