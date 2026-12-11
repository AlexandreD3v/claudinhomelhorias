# Measurement kit (source 066)

**Install destination:** `repo`. Claude Code doesn't read this folder: copy the corpus and scripts into a test repository. Source: [`sources/066-measurement-kit.md`](../sources/066-measurement-kit.md). Status: parcial (nothing ran against real Claude Code). pt-BR original: [`medicao/`](../../medicao/README.md).

## Method in 6 steps

1. **Fixed corpus** (M1): the same SuiteScript 1.0 scripts, the same prompt.
2. **Arms:** A0 without improvements (`--bare` with a paid API key, or `--safe-mode` with the subscription), one improvement group at a time, and everything on.
3. **Run** (M2): `claude -p` with a fixed model, `--max-turns` and `--max-budget-usd`; random order; a pilot with 3 repetitions before fixing N (≥ 5).
4. **Grading** (M3) on the final files: residual `nlapi`, `@NApiVersion 2.1`, `@NScriptType`, canary rules, tests.
5. **Signals** (M5–M8): compactions, blocks, cost, context.
6. **Report and record** (M4, M11, M13): median and range per arm, wins per script; verdict in the source note and the `Medição` column.

No p-values with a small N. Cost is a list-price estimate.

## Artifacts

Paths relative to `en-us/`.

| # | What it is | Path |
| --- | --- | --- |
| M1 | corpus of 8 SuiteScript 1.0 scripts with answer keys | `measurement/corpus/` |
| M2 | A/B harness (`run-benchmark.sh`) | `measurement/run-benchmark.sh` |
| M3 | objective grader (`grade-result.py`) | `measurement/grade-result.py` |
| M4 | report (`report.py`) | `measurement/report.py` |
| M5 | signals hook (`log-signals.sh`) | `claude/hooks/log-signals.sh` |
| M6 | status line with snapshot | `claude/statusline/status-line-measure.sh` |
| M7 | block log (library + hooks 011/022/024/032) | `claude/hooks/lib-log-block.sh` |
| M8 | local OTel recipe (inactive) | `claude/settings/local-telemetry.example.json, measurement/otel/` |
| M9 | transcript collector (cross-check only) | `measurement/collect-transcripts.py` |
| M10 | skill `measure-improvement` | `claude/skills/measure-improvement/` |
| M11 | measurement template and results folder | `templates/measurement.md, measurement/results/` |
| M12 | measuring in the Claude app guide | `claude-app/guides/measure-improvements-in-the-app.md` |
| M13 | `Medição` index column and PROCESS criterion | `sources/INDEX.md, PROCESS.md` |
| M14 | `/code-review` eval with `/eval-builder` | `measurement/eval-builder.md` |
