# Source 052 — claude-md-management plugin: audit CLAUDE.md and capture session lessons

- **URL:** https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-md-management
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Anthropic (claude-plugins-official, plugin claude-md-management)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/052-anthropic-claude-md-management.md`](../../fontes/052-anthropic-claude-md-management.md)

## Summary

The plugin ships the `claude-md-improver` skill, which audits CLAUDE.md files against current code, and the `/revise-claude-md` command, which captures at the end of a session what was missing. It is persistent-memory maintenance; the risk is bloating CLAUDE.md.

## What was read

- [README](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-md-management): table of the two tools, usage examples.

## Actionable insights

### Insight 1 — claude-md-management plugin: audit CLAUDE.md and capture session lessons

- **Action:** audit periodically and review the diff before accepting
- **When it matters:** stale CLAUDE.md or a new lesson at the end of a session
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** README
- **Checked against official docs:** yes (official repository)

## Artifacts produced

- [`en-us/claude/skills/maintain-claude-md/SKILL.md`](../claude/skills/maintain-claude-md/SKILL.md) (user)

## Conflicts

- **Capture × slim down:** `/revise-claude-md` writes to CLAUDE.md; the memory docs ask for under ~200 lines. Review the diff and move rules into `rules/` or a hook.
- **Overlap with 037:** the separate lessons file is another way to capture without bloating CLAUDE.md.

## Open items

Run the audit on this repository and count how many lines it suggests.
