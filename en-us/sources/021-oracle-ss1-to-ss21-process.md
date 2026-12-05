# Source 021 — Oracle's official process to convert SuiteScript 1.0 to 2.1

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098641577.html
- **Accessed:** 2026-12-05 20:01 (America/Sao_Paulo)
- **Author / site:** Oracle NetSuite Help Center. Pages read: [converting a 1.0 script to 2.1](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098641577.html), [transition to 2.1](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0908090519.html), [1.0 → 2.x API map](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4752722762.html), [unmapped 1.0 APIs](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098633600.html), [1.0 × 2.x differences](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098615298.html), [conversion samples](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098646281.html) and the [upgrade skill](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0818030029.html) workflow.
- **Tema:** ambos
- **Status:** parcial
- **pt-BR original:** [`fontes/021-oracle-processo-ss1-para-ss21.md`](../../fontes/021-oracle-processo-ss1-para-ss21.md)

## Summary

The official process: structure first (JSDoc block with `@NApiVersion 2.1` and `@NScriptType`, `define` with the `N/` modules, a return object with the entry points), then the calls, using the API map. The map is not 1:1, and a 2.1 script **cannot** call 1.0 APIs. Some APIs have no equivalent (date/time via `N/format`, `nlapiEncrypt` via `N/crypto` + `N/encode`, yield/recovery is gone, `setLineItemValues` becomes `Sublist.setSublistValue`, subrecords work differently and are saved with the parent record, CSV import via `N/task`). Then: upload the file, update the script record (API version becomes 2.1, the script type must match), keep script IDs and deployment behavior, validate and test in a sandbox. It serves Claude Code (a checklist skill) and the Claude app (the same checklist as reference in a project, source 023).

## What was read

- The pages above. From the upgrade skill page, the workflow (inventory, analysis, conversion, validation, functional test in a sandbox) and the validation checklist (no `@NApiVersion 1.0/2.0/2.x` left, no `nlapi*`/`nlobj*`, syntax and project checks, runs in a sandbox, logs without 2.1 errors).

## Actionable insights

### Insight 1 — 1.0 → 2.1 conversion checklist (C2)

- **Action:** follow the order structure → calls → unmapped APIs → script record → validation → sandbox. Check the official map for every `nlapi*`/`nlobj*`, never translate from memory; record what has no equivalent.
- **When it matters:** any conversion, with or without the source 020 plugin.
- **Artifact type:** skill
- **Install destination:** `user`
- **Source section:** the conversion, API map, unmapped and differences pages.
- **Checked against official docs:** yes (Oracle Help Center). Not tested on a real script in this session.

## Artifacts produced

- `en-us/claude/skills/convert-suitescript-21/SKILL.md` — destination: `user` (`mirror-of: converter-suitescript-21`).
- pt-BR original: `claude/skills/converter-suitescript-21/SKILL.md`.

## Conflicts

- **2.0 × 2.1.** One side: the target of this repository and of Oracle's skill is always 2.1, including for code on 2.0/2.x. Other side: Oracle itself warns that, for 2.0/2.x server scripts, changing the annotation changes the runtime; it asks you to test the account's 2.1 execution preferences in a sandbox first. The skill does not skip that step.
- **1:1 map × reality.** The map helps, but Oracle says it is not 1:1 and some APIs have no equivalent; mechanical conversion without review is a risk.
- **Validation × production.** A clean conversion does not authorize changing production; the functional sandbox test is mandatory.
- **Source 020:** complementary (the plugin automates; this source is the process the plugin follows, valid without it).

## Open items

- Not tested on a real script. Still to do: convert a sample 1.0 script following the skill and check the result with source 020's `validate` and in a sandbox.
