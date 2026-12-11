<?php

use Workerman\Timer;
use Workerman\Worker;

require __DIR__ . '/../vendor/autoload.php';

$app = require_once __DIR__ . '/../bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

Worker::$pidFile = base_path('storage/framework/workerman/scheduler.pid');
Worker::$logFile = base_path('storage/logs/workerman-scheduler.log');

$argv[0] = __FILE__;

$php = PHP_BINARY;
$artisan = base_path('artisan');

$runSchedule = function () use ($php, $artisan) {
    $output = [];
    $code = 0;
    @exec('"' . $php . '" "' . $artisan . '" schedule:run 2>&1', $output, $code);
    if ($code !== 0) {
        @file_put_contents(
            base_path('storage/logs/scheduler-error.log'),
            date('Y-m-d H:i:s') . ' code=' . $code . ' ' . implode(' | ', $output) . PHP_EOL,
            FILE_APPEND
        );
    }
};

$worker = new Worker('text://127.0.0.1:9601');
$worker->name = 'laravelSchedule';

$worker->onWorkerStart = function () use ($runSchedule) {
    $runSchedule();
    Timer::add(60, $runSchedule);
};

Worker::runAll();
