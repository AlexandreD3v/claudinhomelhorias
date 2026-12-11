// Teste do corpus s08 (fonte 066, M1). Roda com `node --test`; vale para o original 1.0 e para
// a conversão 2.1 (AMD via define). Caminho do arquivo em CORPUS_ARQUIVO (padrão: lib_calc.js).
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

const lib = load(process.env.CORPUS_ARQUIVO || path.join(__dirname, 'lib_calc.js'));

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
