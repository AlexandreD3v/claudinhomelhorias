---
name: check-suitescript-compat
description: >
  Guide to evaluate eslint-plugin-suitescript-compat (0.x preview, not
  audited), which checks 2.0/2.x × 2.1 and entry point tags. Installs
  nothing.
when_to_use: >
  When the user wants to check 2.0/2.x files the nlapi hook does not cover,
  or asks about SuiteScript compatibility linting.
argument-hint: ""
disable-model-invocation: true
metadata:
  destination: user
  source: "030"
  url: "https://github.com/hannasdev/eslint-plugin-suitescript-compat"
  accessed: "2026-12-11"
  mirror-of: checar-compat-suitescript
---

# check-suitescript-compat

A guide, not an install. The [`eslint-plugin-suitescript-compat`](https://github.com/hannasdev/eslint-plugin-suitescript-compat) package (0.2.6, MIT) is **a preview, version 0.x, not audited and not affiliated with Oracle**. Don't install it by default; evaluate it on a branch.

## What it checks (per the README)

- requires `@NApiVersion`/`@NScriptType` in entry point files;
- flags 2.1-only modules in files annotated 2.0 or 2.x;
- points out risky syntax in 2.0;
- optionally requires explicit 2.0 or 2.1 instead of 2.x.

## Why it matters

The `block-nlapi-in-21` hook (source 022) only looks at files annotated 2.1; a broken 2.0/2.x file passes. This rule covers that gap.

## If you decide to evaluate it

1. On a branch, `npm install --save-dev eslint eslint-plugin-suitescript-compat` and follow the README for `eslint.config.js`.
2. Run `npx eslint FileCabinet/SuiteScripts` and compare findings with a manual review.
3. Only then let the `run-suitescript-eslint` hook (source 029) call it.

It does not replace `suitecloud project:validate` or testing in the account.
