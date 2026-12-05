---
name: convert-suitescript-21
description: >
  Oracle's official checklist to convert SuiteScript 1.0 (or 2.0/2.x) to
  SuiteScript 2.1: structure (JSDoc, define, return), calls via the API
  map, unmapped APIs, script record, validation and a sandbox test. Use
  when converting a NetSuite script, with or without Oracle's plugin.
when_to_use: >
  The user asks to convert, migrate or review the conversion of a
  SuiteScript to 2.1, or asks for the 2.1 equivalent of an nlapi*/nlobj*
  call.
argument-hint: "[file]"
metadata:
  destination: user
  source: "021"
  url: "https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098641577.html"
  accessed: "2026-12-05"
  mirror-of: converter-suitescript-21
---

# convert-suitescript-21

Target: **SuiteScript 2.1**, always. A 2.1 script cannot call 1.0 APIs (Oracle).

## Before

- Note the current version (`@NApiVersion`), the script type and the entry points.
- 2.0/2.x server script: test the account's 2.1 execution preferences in a sandbox before changing the annotation.
- Do not translate from memory. Check the [official 1.0 → 2.x map](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4752722762.html) (not 1:1) for every `nlapi*`/`nlobj*`. If Oracle's plugin is installed, use `explain` (the `use-suitecloud-plugin` skill).

## Order

1. **Structure:** a JSDoc block with `@NApiVersion 2.1` and an `@NScriptType` of the **same** type; `define([...N/ modules...], (...) => { ... return { entryPoint }; })`.
2. **Calls:** replace each 1.0 API with the `N/` module from the map. In 2.x, parameters go in an options object.
3. **Unmapped APIs** ([official list](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098633600.html)): date/time via `N/format`; `nlapiEncrypt` via `N/crypto` + `N/encode`; yield/recovery is gone; `setLineItemValues` becomes `Sublist.setSublistValue` per line; subrecords work differently and are saved with the parent record; CSV import via `N/task`; HTTP headers instead of `setContentType`/`setEncoding`; credential replacement is manual. Record each case.
4. **Script record:** upload the file and update the script record (API version 2.1). Keep script IDs and deployment behavior.
5. **Validation:** no `@NApiVersion 1.0/2.0/2.x` left; no `nlapi*`/`nlobj*`; syntax and project checked.
6. **Sandbox:** functional test; logs without 2.1 errors. A clean conversion does not authorize changing production.

## When done, report

Swapped APIs (from → to), unmapped APIs and what was done, risks, and what to test in a sandbox.

Source: 021 (Oracle Help Center: conversion, API map, unmapped, differences, transition). Not tested on a real script.
