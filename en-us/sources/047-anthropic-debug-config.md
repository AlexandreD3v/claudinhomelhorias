# Source 047 — Debug configuration that didn't take effect: /context, /memory, /hooks, /mcp, /doctor

- **URL:** https://code.claude.com/docs/en/debug-your-config
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (Debug your config, Context window)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/047-anthropic-diagnosticar-config.md`](../../fontes/047-anthropic-diagnosticar-config.md)

## Summary

The debug docs split two questions: did the file load? If so, is the instruction well written? `/context` shows what fills context and where it came from; `/memory`, `/hooks`, `/mcp`, `/status` and `/doctor` check each layer. If it loaded and is still ignored, the problem is usually ambiguity, conflict or a long file.

## What was read

- [Debug your config](https://code.claude.com/docs/en/debug-your-config): command table, subdirectory CLAUDE.md loads on demand, adherence drops with vague, conflicting or long instructions.
- [Context window](https://code.claude.com/docs/en/context-window): what fills context.

## Actionable insights

### Insight 1 — Debug configuration that didn't take effect: /context, /memory, /hooks, /mcp, /doctor

- **Action:** follow the checklist before rewriting rules
- **When it matters:** a rule, hook, skill or MCP seems not to work
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Debug your config
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/debug-config/SKILL.md`](../claude/skills/debug-config/SKILL.md) (user)

## Conflicts

- **Overlap with 008:** 008 uses `/context` to slim down; here the focus is configuration that didn't take effect.
- **Loaded × obeyed:** the source 038 hook proves loading; guaranteed obedience needs a blocking hook (source 022).

## Open items

Run the checklist on a real ignored-rule case.
