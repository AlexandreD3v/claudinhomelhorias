/**
 * Corpus de medição s06 (fonte 066, M1). SuiteScript 1.0: Mass Update com load/submit.
 * Código original deste repositório, escrito para teste; não é exemplo da Oracle.
 */
function massUpdate(recType, recId) {
  var rec = nlapiLoadRecord(recType, recId);
  var base = parseFloat(rec.getFieldValue('baseprice')) || 0;
  rec.setFieldValue('custitem_adjusted_price', (base * 1.08).toFixed(2));
  nlapiSubmitRecord(rec);
  nlapiLogExecution('DEBUG', 'price', recType + ':' + recId);
}
