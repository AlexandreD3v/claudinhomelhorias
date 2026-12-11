/**
 * Measurement corpus s03 (source 066, M1). SuiteScript 1.0: Suitelet with a form.
 * Original code from this repository, written for testing; not an Oracle sample.
 */
function suitelet(request, response) {
  if (request.getMethod() == 'GET') {
    var form = nlapiCreateForm('Customer balance');
    form.addField('custpage_customer', 'select', 'Customer', 'customer');
    form.addSubmitButton('Look up');
    response.writePage(form);
    return;
  }
  var id = request.getParameter('custpage_customer');
  var balance = nlapiLookupField('customer', id, 'balance');
  nlapiLogExecution('DEBUG', 'balance', 'customer=' + id);
  response.write('Balance: ' + balance);
}
