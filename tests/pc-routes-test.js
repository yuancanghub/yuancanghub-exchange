// 来源：源仓HUB | https://yuancanghub.com
const assert = require('assert');
const fs = require('fs');
const path = require('path');
const vm = require('vm');
const pc = path.resolve(__dirname, '../pc');
const babel = require(path.join(pc, 'node_modules/babel-core'));
const eager = [];
let auth;
class Router {
  constructor(options) { this.routes = options.routes; }
  beforeEach(guard) { this.guard = guard; }
}
function load(file) {
  const exports = {};
  const code = babel.transform(fs.readFileSync(file, 'utf8'), {
    babelrc: false,
    plugins: [path.join(pc, 'node_modules/babel-plugin-transform-es2015-modules-commonjs'), path.join(pc, 'node_modules/babel-plugin-syntax-dynamic-import')]
  }).code;
  vm.runInNewContext(code, {
    exports,
    localStorage: {getItem() { return auth; }},
    require(name) {
      if (name === 'vue') return {use() {}};
      if (name === 'vue-router') return Router;
      if (name.startsWith('@/views/')) { eager.push(name); return {view: name}; }
      return {__esModule: true, default: load(path.resolve(path.dirname(file), name + '.js'))};
    }
  }, {filename: file});
  return exports.default;
}
const router = load(path.join(pc, 'src/router/index.js'));
assert.deepStrictEqual(eager, ['@/views/home'], 'Only the home page should load eagerly');
assert(router.routes.find(route => route.name === 'home').component.view === '@/views/home');
for (const route of router.routes) {
  if (route.component && !Array.isArray(route.component) && route.name !== 'home') {
    assert.strictEqual(typeof route.component, 'function', 'Page must remain available as an async component: ' + route.path);
  }
}
for (const page of ['/wallet/assets/exchange', '/profile/index', '/order/exchange', '/setting']) {
  let target;
  router.guard({path: page}, {}, next => { target = next; });
  assert.strictEqual(target.path, '/sign-in', 'Protected pages must still require login');
}
for (const page of ['/home', '/exchange/btcusdt', '/option', '/sign-in']) {
  router.guard({path: page}, {}, next => assert.strictEqual(next, undefined));
}
auth = 'signed-in';
router.guard({path: '/wallet/assets/exchange'}, {}, next => assert.strictEqual(next, undefined));
console.log('PASS: only home loads eagerly; async routes and login guards are preserved');
