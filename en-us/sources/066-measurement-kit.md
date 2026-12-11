# Source 066 — Measurement kit: proving whether the improvements work

- **URL:** https://code.claude.com/docs/en/monitoring-usage (main; other pages below)
- **Accessed:** 2026-12-11 18:50 (America/Sao_Paulo)
- **Author / site:** Official Claude Code documentation (monitoring, costs, statusline, headless, cli-reference, env-vars, hooks, sessions, eval-builder, analytics)
- **Tema:** ambos
- **Status:** parcial
- **pt-BR original:** [`fontes/066-kit-medicao.md`](../../fontes/066-kit-medicao.md)

## Summary

Sources 001–065 say what to do, but nothing showed whether it works. The official docs provide the signals: OpenTelemetry with cost, tokens, compactions and hook blocks; `/usage`; the status line JSON; and `claude -p --output-format json` with `total_cost_usd`. They also show how to run without customizations (`--bare`, `--safe-mode`), which allows a baseline. The kit combines that with our own SuiteScript 1.0 corpus, an objective grader (residual nlapi, 2.1 annotation, canary rules, tests) and an A/B report, and records each source's verdict in the index's new `Medição` column. Plan approved by Alexandre on Dec 11.

## What was read

- [Monitoring](https://code.claude.com/docs/en/monitoring-usage): variables `CLAUDE_CODE_ENABLE_TELEMETRY`, `OTEL_*`; `claude_code.*` metrics; `compaction`, `hook_execution_complete` (`num_blocking`), `skill_activated`, `tool_result` events; `prompt.id`.
- [Manage costs](https://code.claude.com/docs/en/costs): `/usage` (`/stats`), the `Prompt cache (main)` line, `/insights` (uses plan quota; report in `~/.claude/usage-data/`).
- [Status line](https://code.claude.com/docs/en/statusline): `cost.*`, `context_window.*`, `prompt_cache`, `session_id` fields.
- [Headless](https://code.claude.com/docs/en/headless): `--output-format json` with `total_cost_usd`; `--bare` (skips hooks, skills, CLAUDE.md and auto memory; needs `ANTHROPIC_API_KEY`).
- [CLI reference](https://code.claude.com/docs/en/cli-reference): `--safe-mode`, `--max-budget-usd`, `--max-turns`, `--no-session-persistence`, `--permission-mode`, `--model`, `--setting-sources`.
- [Environment variables](https://code.claude.com/docs/en/env-vars): project and local settings can't set the OpenTelemetry exporter variables or `CLAUDE_CONFIG_DIR`.
- [Hooks](https://code.claude.com/docs/en/hooks): inputs of `PreCompact` (`trigger`), `SessionStart` (`source`), `SessionEnd` (`reason`), `PostToolUseFailure` (`tool_name`).
- [Sessions](https://code.claude.com/docs/en/sessions): JSONL transcripts in `~/.claude/projects/`; internal format.
- [Eval builder](https://code.claude.com/docs/en/eval-builder): `/code-review` Recall/Noise; beta; needs a subscription and telemetry; uses quota.
- [Analytics](https://code.claude.com/docs/en/analytics): dashboards only for Teams/Enterprise and Console.
- [OpenTelemetry Collector — file exporter](https://github.com/open-telemetry/opentelemetry-collector-contrib/tree/main/exporter/fileexporter): `path` required; core and contrib distributions.
- [ccusage](https://github.com/ccusage/ccusage): reads the local JSONL files and aggregates tokens and cost (docs only; not run).

## Actionable insights

### Insight 1 — official signals instead of impressions

- **Action:** turn on OTel (local, no prompts), save the status line snapshot and an event log via hooks; use `/usage` and the `-p` JSON
- **When it matters:** whenever you want to compare sessions
- **Artifact type:** settings + hook + script
- **Install destination:** user (OTel settings, status line), project (hooks)
- **Source section:** Monitoring; Status line; Hooks
- **Checked against official docs:** yes

### Insight 2 — A/B with a baseline and an objective grader

- **Action:** same corpus, an arm without improvements (`--bare` or `--safe-mode`) against one group at a time; grade the final files, not the conversation
- **When it matters:** before calling an improvement "working"
- **Artifact type:** corpus + repository scripts
- **Install destination:** repo (`medicao/` folder; mirror `en-us/measurement/`)
- **Source section:** Headless; CLI reference
- **Checked against official docs:** yes (flags); the protocol is ours

### Insight 3 — record the verdict per source

- **Action:** a "Measurement" section in the note and a `Medição` column in the index; `publicado` now requires a measurement or "not measurable"
- **When it matters:** when closing a source
- **Artifact type:** process (template, PROCESS.md, index)
- **Install destination:** repo
- **Source section:** — (repository decision)
- **Checked against official docs:** not applicable

## Numbering decision

The kit has a source number (066) because the repository convention numbers every processed site, and the kit comes from reading official pages not yet recorded. Artifacts live in three areas: `medicao/` (destination `repo`: corpus, scripts and results; mirror `en-us/measurement/`), `claude/` (hooks, status line, settings, skill) and `claude-app/` (app guide). One commit per artifact (M1–M14), an exception Alexandre asked for.

## Artifacts produced

Each item has a pt-BR original (names in [`USAGE.md`](../USAGE.md)).
- **M8** — [`en-us/claude/settings/local-telemetry.example.json`](../claude/settings/local-telemetry.example.json) (user; inactive; no `OTEL_LOG_USER_PROMPTS`) and [`en-us/measurement/otel/`](../measurement/otel/README.md) (repo; local Collector with a file exporter)
- **M5** — [`en-us/claude/hooks/log-signals.sh`](../claude/hooks/log-signals.sh) + [`log-signals-block.json`](../claude/hooks/log-signals-block.json) (project; JSONL of SessionStart, PreCompact, Stop, PostToolUseFailure and SessionEnd)
- **M6** — [`en-us/claude/statusline/status-line-measure.sh`](../claude/statusline/status-line-measure.sh) (user; saves `~/.claude/measurement/last-<session>.json` and draws with 048)
- **M7** — [`en-us/claude/hooks/lib-log-block.sh`](../claude/hooks/lib-log-block.sh) (project) and one log line before each `exit 2` in `protect-files`, `block-nlapi-in-21`, `block-suitecloud-deploy` and `protect-compiled-js`; same exit codes and messages (retested)
- **M1** — [`en-us/measurement/corpus/`](../measurement/corpus/README.md) (repo; 8 original 1.0 scripts, `answer-key.json`, standard prompt, canary rules C1–C5, example arms, `node --test` test for s08)
- **M3** — [`en-us/measurement/grade-result.py`](../measurement/grade-result.py) (repo; grader) and [`en-us/measurement/selftest/lib_calc_21.js`](../measurement/selftest/lib_calc_21.js) (reference s08 conversion, for self-test)
- **M2** — [`en-us/measurement/run-benchmark.sh`](../measurement/run-benchmark.sh) (repo; A/B harness) and [`en-us/measurement/selftest/fake-claude.sh`](../measurement/selftest/fake-claude.sh) (test without the API)
- **M4** — [`en-us/measurement/report.py`](../measurement/report.py) (repo; median and range per arm, wins per script, OTel compactions and blocks, suggested verdict)
- **M9** — [`en-us/measurement/collect-transcripts.py`](../measurement/collect-transcripts.py) (repo; cross-check only; internal format)
- **M14** — [`en-us/measurement/eval-builder.md`](../measurement/eval-builder.md) (project; `/code-review` Recall/Noise; needs a subscription and telemetry; uses quota)
- **M12** — [`en-us/claude-app/guides/measure-improvements-in-the-app.md`](../claude-app/guides/measure-improvements-in-the-app.md) (app-claude; protocol with 3 corpus scripts, the M3 grader and a manual rubric)
- **M10** — [`en-us/claude/skills/measure-improvement/SKILL.md`](../claude/skills/measure-improvement/SKILL.md) (user; metric per source group, quick signal, A/B, record)
- **M11** — [`en-us/templates/measurement.md`](../templates/measurement.md), [`en-us/measurement/results/`](../measurement/results/README.md) with `SUMMARY.md`, and the "Measurement" section in [`en-us/templates/source.md`](../templates/source.md) (repo)
- **M13** — `Medição` column in [`sources/INDEX.md`](INDEX.md) (65 older sources as `not measured`) and a new section in [`PROCESS.md`](../PROCESS.md): `publicado` requires a measurement verdict; closing step 2 in [`SITE-ANALYSIS-GUIDE.md`](../SITE-ANALYSIS-GUIDE.md) mentions the column

## Conflicts

- **Baseline `--bare` × `--safe-mode`:** `--bare` is the cleanest (skips hooks, skills, CLAUDE.md and auto memory), but needs `ANTHROPIC_API_KEY`, i.e. the **paid API**. `--safe-mode` uses the subscription, but the docs say some managed configuration stays on. The harness accepts both; record which one you used.
- **OTel × transcripts × ccusage:** OTel is the official channel; transcripts have an internal format that may change (the docs say so); ccusage reads the transcripts. The report uses OTel and the `-p` JSON; the transcript collector (M9) only cross-checks.
- **Cost:** Claude Code's figure is a list-price estimate, not billing. On a subscription it works as a token measure.
- **Commands that use quota:** `/insights` and `/eval-builder` consume plan usage; `/eval-builder` doesn't work with an API key and needs telemetry on.
- **OTel in project settings:** the repository usually suggests project settings, but OTel exporter variables only apply in user (or managed) settings. M8 goes to `user`.
- **M7 changes published hooks (011, 022, 024, 032):** the change only adds a log line before each block; without the library installed, the hook behaves as before. Retested with the same cases.
- **M13 × the "publicado = push + test" premise:** the premise stays; M13 adds the measurement (or "not measurable") as a third condition. Older sources stay `not measured` until someone measures them.
- **Corpus tests with `node --test` × Jest (031):** the corpus uses Node's built-in runner to avoid a package dependency; in a real project the standard is still source 031's Jest.

## Open items

Nothing was run against real Claude Code: the harness, grader and report were tested with a fake `claude` and simulated data. Still to do: the pilot (1 script × 2 arms × 3 repetitions), checking that arm A0 comes out clean (`/status`, `/hooks`, empty 038 log), starting the M8 Collector and measuring the sources. `-p` JSON fields other than `total_cost_usd` and `session_id` were not verified (the harness writes `null` when missing).
