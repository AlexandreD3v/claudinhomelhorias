---
name: suitescript-21-templates
description: >
  Minimal SuiteScript 2.1 skeletons per script type (User Event, Scheduled,
  Map/Reduce, RESTlet, Suitelet, Client) with valid JSDoc tags and entry
  points.
when_to_use: >
  When creating a new SuiteScript script or rewriting a 1.0 script from
  scratch in 2.1.
argument-hint: "[script type]"
metadata:
  destination: user
  source: "045"
  url: "https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4387172495.html"
  accessed: "2026-12-11"
  mirror-of: modelos-suitescript-21
---

# suitescript-21-templates

Minimal SuiteScript 2.1 skeletons per script type. Sources: [Script Types](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4387172495.html), [JSDoc tags](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/bridgehead_4387808822.html) e [entry point validation](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4527904430.html). Optional tags such as `@NModuleScope`: check the tags page before using them; don't invent.

Every entry point file needs `@NApiVersion` and `@NScriptType` in the JSDoc comment and must return at least one valid entry point for its type, or upload fails validation.

## User Event (`UserEventScript`): `beforeLoad`, `beforeSubmit`, `afterSubmit`

```js
/**
 * @NApiVersion 2.1
 * @NScriptType UserEventScript
 */
define(['N/log'], (log) => {
  const afterSubmit = (context) => {
    log.debug({ title: 'afterSubmit', details: context.type });
  };
  return { afterSubmit };
});
```

## Scheduled (`ScheduledScript`): `execute`

```js
/**
 * @NApiVersion 2.1
 * @NScriptType ScheduledScript
 */
define(['N/runtime', 'N/log'], (runtime, log) => {
  const execute = (context) => {
    log.audit({ title: 'remaining', details: runtime.getCurrentScript().getRemainingUsage() });
  };
  return { execute };
});
```

## Map/Reduce (`MapReduceScript`): `getInputData`, `map`, `reduce`, `summarize`

```js
/**
 * @NApiVersion 2.1
 * @NScriptType MapReduceScript
 */
define(['N/log'], (log) => {
  const getInputData = () => [];
  const map = (context) => { context.write({ key: context.key, value: context.value }); };
  const reduce = (context) => {};
  const summarize = (summary) => { log.audit({ title: 'usage', details: summary.usage }); };
  return { getInputData, map, reduce, summarize };
});
```

## RESTlet (`Restlet`): `get`, `post`, `put`, `delete`

```js
/**
 * @NApiVersion 2.1
 * @NScriptType Restlet
 */
define([], () => {
  const get = (params) => ({ ok: true });
  return { get };
});
```

## Suitelet (`Suitelet`): `onRequest`; Client (`ClientScript`): `pageInit`, `fieldChanged`, `saveRecord` and others

Follow the same pattern; check the full entry point list on the type page in [Script Types](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4387172495.html).

If the project uses `eslint-plugin-suitescript` (source 029), it also validates entry points; when they disagree, Oracle's docs win.
