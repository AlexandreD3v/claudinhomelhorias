/**
 * Measurement corpus s04 (source 066, M1). SuiteScript 1.0: Client Script (fieldChanged, validateLine).
 * Original code from this repository, written for testing; not an Oracle sample.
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
