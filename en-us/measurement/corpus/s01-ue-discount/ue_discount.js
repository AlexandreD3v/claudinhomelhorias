/**
 * Measurement corpus s01 (source 066, M1). SuiteScript 1.0: User Event (beforeSubmit).
 * Original code from this repository, written for testing; not an Oracle sample.
 */
function beforeSubmit(type) {
  if (type != 'create' && type != 'edit') return;
  var total = parseFloat(nlapiGetFieldValue('total')) || 0;
  var tier = nlapiGetFieldValue('custbody_tier');
  var pct = tier == 'GOLD' ? 0.1 : (tier == 'SILVER' ? 0.05 : 0);
  nlapiSetFieldValue('custbody_discount', (total * pct).toFixed(2));
  nlapiLogExecution('DEBUG', 'discount', 'tier=' + tier + ' pct=' + pct);
}
