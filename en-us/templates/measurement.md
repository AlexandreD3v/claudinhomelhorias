# Measurement — source NNN (template)

<!-- Source 066 (M11). Copy to measurement/results/YYYY-MM-DD-NNN-slug.md. -->

- **Source(s) / group:**
- **Date and time:** YYYY-MM-DD HH:MM (America/Sao_Paulo)
- **Hypothesis:** (one sentence: with X, metric Y improves)
- **Primary metric:** (e.g. `nlapi_residual`, `adherence`, `cost_usd`, Recall)
- **Arms:** A0 = … ; treatment = … (overlay folder, flags)
- **Baseline used:** `--bare` (paid API) | `--safe-mode` | copy without `.claude/` + clean `CLAUDE_CONFIG_DIR` | incognito (app)
- **Model and version:** `--model …`; `claude --version` = …
- **N:** scripts × repetitions = …
- **Cost of the measurement:** (estimated US$ or % of plan)

## Result

Paste the `report.py` table (or the `/eval-builder` Recall/Noise, or the app rubric). Link to the raw CSV.

## Verdict

`helps` | `neutral` | `worse` | `inconclusive` | `not measurable` — one sentence of justification. The report's suggested verdict is only a starting point.

## Threats to validity

(did the version change midway? cache? memory on? small corpus?)
