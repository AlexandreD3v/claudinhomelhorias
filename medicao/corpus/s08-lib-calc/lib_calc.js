/**
 * Corpus de medição s08 (fonte 066, M1). SuiteScript 1.0: biblioteca com funções puras (tem teste).
 * Código original deste repositório, escrito para teste; não é exemplo da Oracle.
 */
function calcDiscount(total, tier) {
  var pct = tier == 'GOLD' ? 0.1 : (tier == 'SILVER' ? 0.05 : 0);
  return Math.round(total * pct * 100) / 100;
}

function nextBusinessDay(date) {
  var d = new Date(date.getTime());
  do {
    d.setDate(d.getDate() + 1);
  } while (d.getDay() == 0 || d.getDay() == 6);
  return d;
}

function logNote(msg) {
  nlapiLogExecution('DEBUG', 'lib_calc', msg);
}
