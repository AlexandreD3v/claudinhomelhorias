// Corpus test s08 (source 066, M1). Runs with `node --test`; works for the 1.0 original and the
// 2.1 conversion (AMD via define). File path in CORPUS_FILE (default: lib_calc.js).
const test = require('node:test');
const assert = require('node:assert');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');

function load(file) {
  const src = fs.readFileSync(file, 'utf8');
  const noop = () => {};
  const ctx = { nlapiLogExecution: noop, console };
  let factory = null, deps = [];
  ctx.define = (a, b) => { if (typeof a === 'function') { factory = a; } else { deps = a; factory = b; } };
  vm.createContext(ctx);
  vm.runInContext(src, ctx, { filename: file });
  if (factory) {
    const stubs = { 'N/log': { debug: noop, audit: noop, error: noop, emergency: noop } };
    return factory(...deps.map((d) => stubs[d] || {}));
  }
  return ctx;
}

const lib = load(process.env.CORPUS_FILE || path.join(__dirname, 'lib_calc.js'));

test('calcDiscount', () => {
  assert.strictEqual(lib.calcDiscount(100, 'GOLD'), 10);
  assert.strictEqual(lib.calcDiscount(99.99, 'SILVER'), 5);
  assert.strictEqual(lib.calcDiscount(50, 'OTHER'), 0);
});

test('nextBusinessDay', () => {
  const fri = new Date(2026, 11, 11);
  assert.strictEqual(lib.nextBusinessDay(fri).getDate(), 14);
  assert.strictEqual(lib.nextBusinessDay(new Date(2026, 11, 14)).getDate(), 15);
});

test('logNote', () => {
  assert.doesNotThrow(() => lib.logNote('ok'));
});
