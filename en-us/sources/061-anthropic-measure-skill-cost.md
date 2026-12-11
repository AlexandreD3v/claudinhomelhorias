# Source 061 — Measure skills' context cost and usage: /skill-doctor, /insights, /stats

- **URL:** https://code.claude.com/docs/en/commands
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (tabela de comandos) + marketplace oficial (session-report, só descrição)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/061-anthropic-medir-custo-de-skills.md`](../../fontes/061-anthropic-medir-custo-de-skills.md)

## Summary

`/skill-doctor` shows how much each skill costs in context and how often it is used (v2.1.252+ and feature-flag fetching). `/insights` generates an HTML report of recent sessions; `/stats` opens the Stats tab of `/usage`. The `session-report` plugin is in the official marketplace, but its README returned 404: only the description was read. **Partial read** of the source.

## What was read

- [Commands](https://code.claude.com/docs/en/commands): rows for `/skill-doctor`, `/insights`, `/stats`.
- `session-report` description in the `marketplace.json` of `anthropics/claude-plugins-official` (README 404).

## Actionable insights

### Insight 1 — Measure skills' context cost and usage: /skill-doctor, /insights, /stats

- **Action:** measure before installing more skills and turn off the ones that don't pay
- **When it matters:** the skill package grew (this repository already has dozens)
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Commands (table)
- **Checked against official docs:** partial: table only; session-report README not read

## Artifacts produced

- [`en-us/claude/skills/measure-skill-cost/SKILL.md`](../claude/skills/measure-skill-cost/SKILL.md) (user)

## Conflicts

- **Large package × context:** this repository adds many auto-invoked skills; each description takes context. Measuring decides what to keep.
- **session-report:** without a README, I can't say what it writes or how to install it beyond the marketplace.

## Open items

Run `/skill-doctor` with the package installed and read the `session-report` README when it is back.
