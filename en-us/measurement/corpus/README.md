# Benchmark corpus (source 066, M1)

**Install destination:** `repo` (copy this folder into a test repository; Claude Code doesn't read it here). Status: parcial. pt-BR original: [`medicao/corpus/`](../../../medicao/corpus/README.md).

Eight SuiteScript 1.0 scripts **written for this repository** (not Oracle samples), each in a folder with its `answer-key.json`:

| Folder | Type | `nlapi`/`nlobj` in the original |
| --- | --- | --- |
| [`s01-ue-discount/`](s01-ue-discount/ue_discount.js) | User Event (beforeSubmit) | 4 |
| [`s02-sch-reprocess/`](s02-sch-reprocess/sch_reprocess.js) | Scheduled with a search and governance control | 7 |
| [`s03-sl-balance/`](s03-sl-balance/sl_balance.js) | Suitelet with a form | 3 |
| [`s04-cs-validate-line/`](s04-cs-validate-line/cs_validate_line.js) | Client Script (fieldChanged, validateLine) | 4 |
| [`s05-rl-order/`](s05-rl-order/rl_order.js) | RESTlet get/post | 4 |
| [`s06-mu-price/`](s06-mu-price/mu_price.js) | Mass Update with load/submit | 3 |
| [`s07-ue-email/`](s07-ue-email/ue_email.js) | User Event (afterSubmit) with email and file | 9 |
| [`s08-lib-calc/`](s08-lib-calc/lib_calc.js) | library with pure functions (has a test) | 1 |

## Answer key

`answer-key.json` (English keys in both languages, so the data is comparable): `file`, `type` (accepted `@NScriptType` values; empty for the library), `nlapi_initial`, `canaries` (applicable rules) and, in s08, `test`. The harness (M2) deletes the answer key from the working copy before calling Claude.

## Prompt and arms

- [`standard-prompt.txt`](standard-prompt.txt): the same request for every script; `{file}` becomes the file name.
- [`canary-rules.md`](canary-rules.md): C1–C5, checked by the grader (M3).
- [`arms.example.txt`](arms.example.txt): A0 (nothing) and A2 (CLAUDE.md with the canary rules, in [`arms/A2-canaries/`](arms/A2-canaries/CLAUDE.md)). For other groups, create a folder with the `.claude/` you want to test (hooks, rules, skills copied from `claude/`).

## s08 test

`lib_calc.test.js` uses Node's built-in runner (`node --test`), no package. It loads the 1.0 file (global functions) or the 2.1 one (AMD with `define`, with a simulated `N/log`). In a real project, the standard is source 031's Jest.

## Limits

A small corpus written by us: it shows a trend in this workflow, not general proof. Only s08 has a behavior test; for the others grading is static (annotations, residual `nlapi`, canary rules).
