---
name: verify-in-sandbox
description: >
  Experimental guide to suitescript-verify (sandbox-only probes, human write
  approval). New, unaudited package; installs nothing.
when_to_use: >
  Only when the user types /verify-in-sandbox.
argument-hint: ""
disable-model-invocation: true
metadata:
  destination: user
  source: "043"
  url: "https://github.com/nemchik/suitescript-verify"
  accessed: "2026-12-11"
  mirror-of: verificar-em-sandbox
---

# verify-in-sandbox

**Experimental, guide only.** [`suitescript-verify`](https://github.com/nemchik/suitescript-verify) (npm 3.0.0, MIT, published Dec 9, 2026) is very new, single-author and **not audited**. Don't install it by default.

## What it promises (README and `guide/agents.md`)

- Probes that run **only in a sandbox** to find out what a module actually does, instead of guessing.
- Every write needs a person's approval in the terminal.
- Output scrubbed of account identifiers.
- "Never accepts Oracle's license": you install Oracle's CLI separately.

## Setup (done by a person)

It needs a certificate, a role and a deployed runner (RESTlet) in the account. Claude should do none of this (see the source 024 hook).

## When to consider it

A behavior question the docs don't settle (e.g. what a field returns on a record type). First try Oracle's docs and a Jest test (source 031).

## If you decide to evaluate it

1. Read the package code and `guide/agents.md` in the repository.
2. Install in a test directory, pointing at a disposable sandbox.
3. Keep write approval on.
