/**
 * Measurement corpus s07 (source 066, M1). SuiteScript 1.0: User Event (afterSubmit) with email and file.
 * Original code from this repository, written for testing; not an Oracle sample.
 */
function afterSubmit(type) {
  if (type != 'create') return;
  var id = nlapiGetRecordId();
  var customer = nlapiGetFieldValue('entity');
  var email = nlapiLookupField('customer', customer, 'email');
  if (!email) return;
  var csv = 'order,total\n' + nlapiGetFieldValue('tranid') + ',' + nlapiGetFieldValue('total');
  var file = nlapiCreateFile('order_' + id + '.csv', 'CSV', csv);
  nlapiSendEmail(nlapiGetUser(), email, 'Order received', 'Summary attached.', null, null, { transaction: id }, file);
  nlapiLogExecution('AUDIT', 'email', 'order=' + id);
}
