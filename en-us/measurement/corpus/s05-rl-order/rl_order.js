/**
 * Measurement corpus s05 (source 066, M1). SuiteScript 1.0: RESTlet get/post.
 * Original code from this repository, written for testing; not an Oracle sample.
 */
function getOrder(datain) {
  var rec = nlapiLoadRecord('salesorder', datain.id);
  return { id: datain.id, status: rec.getFieldValue('status'), total: rec.getFieldValue('total') };
}

function postOrder(datain) {
  var rec = nlapiCreateRecord('salesorder');
  rec.setFieldValue('entity', datain.customer);
  rec.selectNewLineItem('item');
  rec.setCurrentLineItemValue('item', 'item', datain.item);
  rec.setCurrentLineItemValue('item', 'quantity', datain.qty);
  rec.commitLineItem('item');
  var id = nlapiSubmitRecord(rec, true);
  nlapiLogExecution('AUDIT', 'order', 'created=' + id);
  return { id: id };
}
