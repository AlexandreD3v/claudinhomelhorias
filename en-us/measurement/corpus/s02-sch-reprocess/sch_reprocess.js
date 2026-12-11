/**
 * Measurement corpus s02 (source 066, M1). SuiteScript 1.0: Scheduled with a search and governance control.
 * Original code from this repository, written for testing; not an Oracle sample.
 */
function reprocess(type) {
  var ctx = nlapiGetContext();
  var filters = [new nlobjSearchFilter('custbody_reprocess', null, 'is', 'T')];
  var columns = [new nlobjSearchColumn('tranid')];
  var results = nlapiSearchRecord('salesorder', null, filters, columns) || [];
  for (var i = 0; i < results.length; i++) {
    if (ctx.getRemainingUsage() < 100) {
      nlapiScheduleScript(ctx.getScriptId(), ctx.getDeploymentId());
      return;
    }
    nlapiSubmitField('salesorder', results[i].getId(), 'custbody_reprocess', 'F');
  }
  nlapiLogExecution('AUDIT', 'reprocess', 'processed=' + results.length);
}
