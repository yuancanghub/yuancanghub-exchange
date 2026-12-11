#!/bin/sh
# 来源：源仓HUB | https://yuancanghub.com
# 项目根目录一键启动：WebSocket 服务 + 行情采集

ROOT=$(cd "$(dirname "$0")" && pwd)
cd "$ROOT" || exit 1

PHP=${PHP_BIN:-php}

echo "[1/3] 启动 WebSocket 服务 (option / swap)"
$PHP artisan workerman option start --d
$PHP artisan workerman swap start --d

sleep 2

echo "[2/3] 启动现货行情采集"
cd "$ROOT/public/exchange" && sh wss_start.sh || echo "现货采集启动失败"

sleep 1

echo "[3/3] 启动合约行情采集"
cd "$ROOT/public/swap" && sh swap_start.sh || echo "合约采集启动失败"

echo ""
echo "启动完成，端口检查:"
echo "  ss -lntp | grep -E '1236|1238|2346|2348'"
echo ""
echo "停止方式:"
echo "  cd $ROOT/public/exchange && sh wss_stop.sh"
echo "  cd $ROOT/public/swap && sh swap_stop.sh"
echo "  $PHP artisan workerman option stop"
echo "  $PHP artisan workerman swap stop"
