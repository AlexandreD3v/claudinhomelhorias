---
name: modelos-suitescript-21
description: >
  Esqueletos mínimos de SuiteScript 2.1 por tipo de script (User Event,
  Scheduled, Map/Reduce, RESTlet, Suitelet, Client) com tags JSDoc e entry
  points válidos.
when_to_use: >
  Ao criar um script SuiteScript novo ou reescrever um 1.0 do zero em 2.1.
argument-hint: "[tipo de script]"
metadata:
  destino: usuario
  fonte: "045"
  url: "https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4387172495.html"
  acesso: "2026-12-11"
---

# modelos-suitescript-21

Esqueletos mínimos de SuiteScript 2.1 por tipo de script. Fontes: [Script Types](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4387172495.html), [tags JSDoc](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/bridgehead_4387808822.html) e [validação de entry point](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4527904430.html). Tags opcionais como `@NModuleScope`: confira na página de tags antes de usar; não invente.

Todo arquivo de entry point precisa de `@NApiVersion` e `@NScriptType` no comentário JSDoc e deve devolver pelo menos um entry point válido do tipo, senão o upload falha na validação.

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
    log.audit({ title: 'restante', details: runtime.getCurrentScript().getRemainingUsage() });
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
  const summarize = (summary) => { log.audit({ title: 'uso', details: summary.usage }); };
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

## Suitelet (`Suitelet`): `onRequest`; Client (`ClientScript`): `pageInit`, `fieldChanged`, `saveRecord` e outros

Siga o mesmo padrão; confira a lista completa de entry points na página do tipo em [Script Types](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4387172495.html).

Se o projeto usa o `eslint-plugin-suitescript` (fonte 029), ele também valida entry points; em divergência, vale a doc da Oracle.
