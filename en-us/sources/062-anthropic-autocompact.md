# Source 062 — /autocompact: choose when automatic compaction happens

- **URL:** https://code.claude.com/docs/en/model-config
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (model config, commands, sub-agents)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/062-anthropic-autocompact.md`](../../fontes/062-anthropic-autocompact.md)

## Summary

The auto-compact window sets how full context gets before Claude Code compacts. `/autocompact 500k` saves it for the current model in user settings; `autoCompactWindow` applies to all models; `--autocompact` applies per launch; `CLAUDE_CODE_AUTO_COMPACT_WINDOW` beats the others. Subagents have their own `autoCompactWindow` (v2.1.296+). Minimum 100K; capped at the model's window.

## What was read

- [Model config › Set the auto-compact window](https://code.claude.com/docs/en/model-config): where to set it, formats (`200000`, `500k`, `1M`, `200`), precedence, cap.
- [Commands](https://code.claude.com/docs/en/commands): `/autocompact [auto|<tokens>]`.
- [Sub-agents](https://code.claude.com/docs/en/sub-agents): `autoCompactWindow` (v2.1.296+).

## Actionable insights

### Insight 1 — /autocompact: choose when automatic compaction happens

- **Action:** test a window and compare quality and cost
- **When it matters:** long sessions that compact too early or too late
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Model config › Set the auto-compact window
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/tune-autocompact/SKILL.md`](../claude/skills/tune-autocompact/SKILL.md) (user)

## Conflicts

- **Compacting late × cost and attention:** a larger window keeps more detail, but each turn costs more and long rules get less attention.
- **Relation to 004/007/036:** slimming (004), compaction instructions (007) and memory hooks (036) still apply with any window.

## Open items

Measure a session with `auto` and another with a smaller window and compare.
