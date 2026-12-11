# Source 030 — Check 2.0/2.x × 2.1 compatibility with eslint-plugin-suitescript-compat (guide only)

- **URL:** https://github.com/hannasdev/eslint-plugin-suitescript-compat
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** hannasdev/eslint-plugin-suitescript-compat (comunitário, preview, MIT)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/030-eslint-plugin-suitescript-compat.md`](../../fontes/030-eslint-plugin-suitescript-compat.md)

## Summary

A preview ESLint plugin that requires entry point tags and flags 2.1-only modules in 2.0/2.x files. It covers the gap in the source 022 hook. Since it is 0.x and not audited, it becomes a guide skill only; nothing is installed by default.

## What was read

- [README](https://github.com/hannasdev/eslint-plugin-suitescript-compat): rules, preview and non-affiliation notices; npm 0.2.6 (MIT).

## Actionable insights

### Insight 1 — cover the 2.0/2.x files the 022 hook lets through

- **Action:** evaluate on a branch before wiring it into the 029 hook
- **When it matters:** codebases mixing 2.0, 2.x and 2.1
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** plugin README
- **Checked against official docs:** no official docs; community package

## Artifacts produced

- [`en-us/claude/skills/check-suitescript-compat/SKILL.md`](../claude/skills/check-suitescript-compat/SKILL.md) (user; guide, installs nothing)

## Conflicts

- **Coverage × maturity:** it covers a real gap, but it is a single-author 0.x preview. So it stays a guide, not a dependency.

## Open items

Evaluate on a real project and decide whether it becomes a recommendation.
