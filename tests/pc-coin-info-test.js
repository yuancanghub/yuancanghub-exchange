// 来源：源仓HUB | https://yuancanghub.com
const assert = require('assert');
const fs = require('fs');
const path = require('path');
const vm = require('vm');
const pc = path.resolve(__dirname, '../pc');
const parser = require(path.join(pc, 'node_modules/babylon'));
const traverse = require(path.join(pc, 'node_modules/babel-traverse')).default;
const source = fs.readFileSync(path.join(pc, 'src/views/exchange/make-deal.vue'), 'utf8').split('<script>')[1].split('</script>')[0];
const ast = parser.parse(source, {sourceType: 'module', plugins: ['objectRestSpread']});
let node;
traverse(ast, {ObjectMethod(p) { if (p.node.key.name === 'getCoinInfo') node = p.node; }});
assert(node, 'Coin-info method missing');
const calls = [];
const api = {getCoinInfo(data) { calls.push(data); return Promise.resolve({coin: data.coin_name}); }};
const method = vm.runInNewContext('({' + source.slice(node.start, node.end) + '}).getCoinInfo', {Market: api, console: {log() {}}});
(async () => {
  for (const symbol of [null, undefined, '', 0, {}, []]) method.call({symbol, lang: 'cn'});
  assert.strictEqual(calls.length, 0, 'Missing symbols must wait for market data');
  for (const [symbol, coin] of [['btcusdt', 'btc'], ['ethbtc', 'eth']]) {
    const state = {symbol, lang: 'cn'};
    method.call(state);
    await Promise.resolve();
    assert.strictEqual(calls[calls.length - 1].coin_name, coin);
    assert.strictEqual(state.detail.coin, coin);
  }
  console.log('PASS: coin info waits for a symbol, then loads normally for USDT and BTC pairs');
})().catch(error => { console.error(error); process.exit(1); });
