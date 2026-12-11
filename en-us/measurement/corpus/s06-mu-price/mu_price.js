/**
 * Measurement corpus s06 (source 066, M1). SuiteScript 1.0: Mass Update with load/submit.
 * Original code from this repository, written for testing; not an Oracle sample.
 */
function massUpdate(recType, recId) {
  var rec = nlapiLoadRecord(recType, recId);
  var base = parseFloat(rec.getFieldValue('baseprice')) || 0;
  rec.setFieldValue('custitem_adjusted_price', (base * 1.08).toFixed(2));
  nlapiSubmitRecord(rec);
  nlapiLogExecution('DEBUG', 'price', recType + ':' + recId);
}
