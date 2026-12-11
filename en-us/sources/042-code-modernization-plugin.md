# Source 042 — Official code-modernization plugin applied to SuiteScript conversion

- **URL:** https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-modernization
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Anthropic (claude-plugins-official, plugin code-modernization)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/042-plugin-code-modernization.md`](../../fontes/042-plugin-code-modernization.md)

## Summary

The official `code-modernization` plugin organizes a modernization in stages, with a brief you approve, a verify stage that seeks to prove equivalence and the rule that nothing edits legacy code. The skill explains how to use it for 1.0 → 2.1 conversion, alongside Oracle's skill (source 020) and Jest tests (source 031).

## What was read

- [Plugin README](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-modernization): install, `/code-modernization:modernize`, stages, `analysis/<name>/`, many-agents warning.

## Actionable insights

### Insight 1 — convert with approval and proof

- **Action:** install the plugin and pilot one module
- **When it matters:** large conversions
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** plugin README
- **Checked against official docs:** yes (official Anthropic repository)

## Artifacts produced

- [`en-us/claude/skills/modernize-with-proof/SKILL.md`](../claude/skills/modernize-with-proof/SKILL.md) (user)

## Conflicts

- **Generic × specific:** the plugin works for any language; the 1.0 → 2.1 API map comes from Oracle's skill (source 020).
- **"Proof" × test:** `verify` only proves something with an executable test or a sandbox.

## Open items

Pilot on a real module and measure cost and quality.
