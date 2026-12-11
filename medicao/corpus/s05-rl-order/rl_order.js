/**
 * Corpus de medição s05 (fonte 066, M1). SuiteScript 1.0: RESTlet get/post.
 * Código original deste repositório, escrito para teste; não é exemplo da Oracle.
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
