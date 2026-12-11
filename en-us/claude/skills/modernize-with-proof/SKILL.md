---
name: modernize-with-proof
description: >
  Guide to the official code-modernization plugin applied to SuiteScript 1.0
  to 2.1 conversion: approved brief, verification with executable proof,
  legacy untouched.
when_to_use: >
  When the user wants to convert a large module with stages, approval and
  equivalence proof, or asks about the code-modernization plugin.
argument-hint: ""
metadata:
  destination: user
  source: "042"
  url: "https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-modernization"
  accessed: "2026-12-11"
  mirror-of: modernizar-com-prova
---

# modernize-with-proof

A usage guide for the official [`code-modernization`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-modernization) plugin applied to SuiteScript 1.0 → 2.1 conversion. The plugin is not copied here.

## Install

`/plugin install code-modernization@claude-plugins-official` and run `/code-modernization:modernize`.

## Flow (plugin README)

`modernize-preflight` → `assess` → `map` → `extract-rules` → `review` → `brief` (**you approve**) → `uplift`/`transform`/`reimagine` → `verify` (equivalence proof) → `harden`. Artifacts go to `analysis/<name>/`; "nothing edits your legacy source".

## How to use it for conversion

1. Start with **one pilot module** (the README warns some steps launch many agents).
2. In the `brief`, require the 2.1 target and cite Oracle's `netsuite-suitescript-upgrade` skill (source 020) for the API map; the plugin is generic and doesn't know `nlapi*` → `N/*`.
3. In `verify`, the "proof" must be executable: Jest tests with the official stubs (source 031) or a sandbox run.
4. Review `analysis/` before accepting the transformation.

## Limits

- Cost: many agents on a large codebase.
- Not a substitute for a sandbox test.
