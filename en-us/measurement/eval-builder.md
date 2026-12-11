# `/code-review` eval with `/eval-builder` (source 066, M14)

**Install destination:** `project` — run it in the real conversion repository (not this one). The test set the command creates lives in `.claude/code-review/eval/` and can be committed. Official source: [Eval builder](https://code.claude.com/docs/en/eval-builder). Complements source 053 (skill `review-with-code-review` and `review-template.md`). Status: parcial, not tested. pt-BR original: [`medicao/eval-builder.md`](../../medicao/eval-builder.md).

## What it measures

How many past bugs from your history `/code-review` catches (**Recall**, e.g. `3 of 4 findings caught`) and how many comments it makes on a healthy PR (**Noise**). It measures the **review**, not the conversion: use it for the "review" group (sources 017, 027, 035, 053) and to tune `REVIEW.md`.

## Requirements (from the docs)

- Public beta; Claude Code v2.1.346 or later.
- **Claude subscription** — doesn't work with an API key (`ANTHROPIC_API_KEY`).
- **Telemetry on:** `DISABLE_TELEMETRY`, `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` and a few other settings turn the command off.
- A full clone of a repository whose history includes bug fixes or reverts.
- For code review evals, a session model other than Claude Opus 5 (the docs mention Claude Opus 5.5).
- **Uses quota:** building the set and running the eval count toward usage; before each run Claude shows the number of reviews and the cost limit, and the total can exceed it. By default each PR is reviewed three times.

## Steps for SuiteScript conversion

1. In the conversion repository, run `/eval-builder`. Say where incidents are recorded, or let it use Git history alone.
2. Good candidates: conversion PRs that later needed a fix (a forgotten `nlapi*` call, a wrong `@NScriptType`, a loop that blew governance, an unpaginated search).
3. Check each PR and the bug description; save to `.claude/code-review/eval/`.
4. Run the eval **without** `REVIEW.md` (baseline) and note Recall and Noise.
5. Add rules to `REVIEW.md` for the missed bugs (starting point: source 053's `review-template.md`) and run again.
6. Record both results with the [`templates/measurement.md`](../templates/measurement.md) template in `measurement/results/` and fill the "Measurement" section of source 053 (and 035, if you use the Action).

## Limits

Few buggy PRs give unstable numbers; repeat the run. Not available to organizations with HIPAA enabled (on a subscription).
