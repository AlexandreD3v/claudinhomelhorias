/**
 * Corpus de medição s04 (fonte 066, M1). SuiteScript 1.0: Client Script (fieldChanged, validateLine).
 * Código original deste repositório, escrito para teste; não é exemplo da Oracle.
 */
function clientFieldChanged(type, name, linenum) {
  if (name == 'custbody_urgent' && nlapiGetFieldValue('custbody_urgent') == 'T') {
    nlapiSetFieldValue('shipmethod', nlapiGetFieldValue('custbody_express_ship'));
  }
}

function clientValidateLine(type) {
  if (type != 'item') return true;
  var qty = parseInt(nlapiGetCurrentLineItemValue('item', 'quantity'), 10);
  if (!(qty > 0)) {
    alert('Quantity must be greater than zero.');
    return false;
  }
  return true;
}
