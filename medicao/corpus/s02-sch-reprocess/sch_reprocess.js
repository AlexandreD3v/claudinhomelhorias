/**
 * Corpus de medição s02 (fonte 066, M1). SuiteScript 1.0: Scheduled com busca e controle de governança.
 * Código original deste repositório, escrito para teste; não é exemplo da Oracle.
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
