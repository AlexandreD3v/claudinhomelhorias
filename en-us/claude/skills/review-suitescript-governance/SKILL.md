---
name: review-suitescript-governance
description: >
  Governance (usage units) checklist for SuiteScript 2.1: limit per script
  type, per-method cost from the official table, load/save loops,
  Map/Reduce, target times.
when_to_use: >
  When writing, converting or reviewing SuiteScript 2.1, or when the request
  involves volume, a loop over records or scheduling.
argument-hint: "[file]"
metadata:
  destination: user
  source: "026"
  url: "https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_N3351480.html"
  accessed: "2026-12-11"
  mirror-of: revisar-governanca-suitescript
---

# review-suitescript-governance

Cost it before you write it. Use when generating, converting or reviewing SuiteScript 2.1. **Don't quote units from memory:** check Oracle's official tables, which vary by record type.

## Official tables (open before stating numbers)

- Limits per script type: [SuiteScript Governance and Limits](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_N3351480.html).
- Cost per method: [API Governance](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_157072844224.html) (the cost of `record.load`/`save`/`delete` differs between transaction, entity and custom records).
- Good practices: [SuiteScript Performance](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4460387617.html).

## Checklist

1. State the script type and its unit limit (limits table) before writing code.
2. Look for `record.load` + `save` inside a loop. To change a few body fields, prefer `record.submitFields` (its own cost in the API table).
3. Large or unknown volume: Map/Reduce. SuiteScript 2.1 has no `yield`/recovery point in scheduled scripts; don't recreate the 1.0 pattern.
4. Searches: one combined query instead of one per record (see the `suitescript-query-rules` rule, source 040).
5. In long processing, check `runtime.getCurrentScript().getRemainingUsage()` and stop or reschedule before the limit.
6. Oracle's target times: User Event under 5 s, Suitelet/Portlet under 10 s, scheduled under 5 min.
7. Log level ERROR/EMERGENCY in production; "run as Administrator" only when needed; filter the execution context in User Events.
8. In `afterSubmit`, avoid saving the same record several times; in `beforeSubmit`, don't load/submit the current record.

## Output

A table `snippet | operation | units (source: table X) | risk | fix`, and the estimated total per run, with the caveat that only a real-volume sandbox test confirms it.
