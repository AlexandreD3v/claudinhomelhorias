---
name: measure-improvement
description: >
  Guide to measure whether an improvement from the claudinhomelhorias
  package works: picks the metric per source group, uses quick signals
  (/usage, /context, hook logs) and, when worth it, the 066 kit's A/B
  benchmark, and records the verdict in the source's Measurement section.
when_to_use: >
  When the user asks whether a skill, hook, rule or instruction is helping,
  wants to compare with and without an improvement, or is about to close a
  source as published.
argument-hint: "[source or group]"
metadata:
  destination: user
  source: "066"
  url: "https://code.claude.com/docs/en/monitoring-usage"
  accessed: "2026-12-11"
  mirror-of: medir-melhoria
---

# measure-improvement

Kit: `en-us/measurement/` in the claudinhomelhorias repository (README with the method). Nothing here runs on its own: propose and ask for confirmation before any run that uses quota.

## 1. Hypothesis and metric

Ask which source or group, and write the hypothesis in one sentence ("with X, residual nlapi drops"). Primary metric per group:

| Group (sources) | Primary metric | Where it comes from |
| --- | --- | --- |
| Guards (011, 022, 024, 032) | blocks × violations that slipped through | `.claude/measurement/blocks.tsv` (M7) and the grader (M3) |
| Instructions and memory (013, 036, 037, 038, 052) | canary-rule adherence; retention after compaction | grader (M3); `events.jsonl` (M5); the 038 log |
| Cost and context (001, 002, 004, 007, 008, 019, 062, 064) | cost and tokens per task; context %; compactions | `claude -p` JSON; status line snapshot (M6); OTel (M8) |
| SuiteScript quality (021, 026–031, 040, 042–045) | residual nlapi; tests; ESLint | grader (M3) |
| Review (017, 027, 035, 053) | Recall and Noise | `/eval-builder` (M14) |
| App (003, 014, 023, 041, 044) | rubric + grader | app guide (M12) |
| Guide or idea only (028, 030, 043, 063) | — | record `not measurable` |

## 2. Quick signal (no benchmark)

`/usage` (session cost and cache), `/context`, `/skill-doctor` (cost and use per skill), and the local logs (M5, M6, M7, 038). Good to see whether something loaded and how heavy it is; it doesn't prove an effect.

## 3. A/B benchmark (when the decision matters)

1. Build an arm: a folder with the improvement's `.claude/` or `CLAUDE.md` (example: `corpus/arms/A2-canaries/`).
2. Pilot: `en-us/measurement/run-benchmark.sh -c en-us/measurement/corpus -a <arms> -o <out> -n 3`. First tell the user: each run is a session (uses quota); `--bare` uses the paid API; use a clean `CLAUDE_CONFIG_DIR`.
3. Report: `python3 en-us/measurement/report.py <out>/results.csv --baseline A0 --primary <metric>`.
4. If the pilot is stable, run with N ≥ 5.

## 4. Record

Fill `templates/measurement.md` in `measurement/results/`, the "Measurement" section of the source note and the index `Medição` column (`helps`, `neutral`, `worse`, `inconclusive` or `not measurable`). Don't write `publicado` without push, test and measurement.

## Cautions

Claude Code's cost is a list-price estimate. `/insights` and `/eval-builder` use quota. With a small N, report the median and wins per script; no p-values.
