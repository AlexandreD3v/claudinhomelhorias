---
paths:
  - "**/FileCabinet/SuiteScripts/**/*.js"
  - "**/FileCabinet/SuiteScripts/**/*.ts"
---

<!--
Install destination: project
  Values: project = .claude/rules/  |  user = ~/.claude/rules/
  The only frontmatter field Claude Code reads in a rule is `paths`. Adjust the globs to your SDF project layout.
Source: 022 — https://code.claude.com/docs/en/memory — accessed 2026-12-05 (America/Sao_Paulo)
Content: source 021 — https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098641577.html
pt-BR original: claude/rules/regras-suitescript-21.md. Not tested in Claude Code.
-->

- The target is always SuiteScript 2.1: `@NApiVersion 2.1` and an `@NScriptType` of the same type as the original script. Do not use 2.0 or 2.x in new or converted code.
- A 2.1 script does not call 1.0 APIs: no `nlapi*` and no `nlobj*`. Each replacement comes from the official 1.0 → 2.x map, not from memory; the map is not 1:1.
- `N/` modules come in through `define`; entry points go out in the return object. 2.x API parameters go in an options object.
- A subrecord is saved with its parent record. Dates and times go through `N/format`.
- Do not invent record, field or sublist IDs: check the `netsuite-suitescript-records-reference` skill or the sandbox.
- Keep script IDs, deployment behavior, custom modules and logic.
- 2.0/2.x server script: before changing the annotation, test the account's 2.1 execution preferences in a sandbox.
- When converting, switch the annotation to 2.1 last (the `block-nlapi-in-21` hook blocks 2.1 with leftover `nlapi*`).
