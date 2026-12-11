/**
 * @NApiVersion 2.1
 * @NModuleScope SameAccount
 */
define(['N/log'], (log) => {
  const calcDiscount = (total, tier) => {
    const pct = tier === 'GOLD' ? 0.1 : (tier === 'SILVER' ? 0.05 : 0);
    return Math.round(total * pct * 100) / 100;
  };

  const nextBusinessDay = (date) => {
    const d = new Date(date.getTime());
    do {
      d.setDate(d.getDate() + 1);
    } while (d.getDay() === 0 || d.getDay() === 6);
    return d;
  };

  const logNote = (msg) => {
    log.debug({ title: '[CONV] lib_calc', details: msg });
  };

  return { calcDiscount, nextBusinessDay, logNote };
});
