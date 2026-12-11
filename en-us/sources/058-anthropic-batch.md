# Source 058 — /batch: large-scale change in parallel, one worktree per unit

- **URL:** https://code.claude.com/docs/en/commands
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (tabela de comandos, worktrees)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/058-anthropic-batch.md`](../../fontes/058-anthropic-batch.md)

## Summary

The bundled `/batch <instruction>` skill researches the codebase, splits the work into 5 to 30 independent units and shows the plan; once approved, it launches one background subagent per unit, each in an isolated worktree, which implements, runs tests and opens a PR or reports. Requires a git repository (or a `WorktreeCreate` hook).

## What was read

- [Commands](https://code.claude.com/docs/en/commands): `/batch` row.
- [Worktrees](https://code.claude.com/docs/en/worktrees): worktree isolation.

## Actionable insights

### Insight 1 — /batch: large-scale change in parallel, one worktree per unit

- **Action:** use it when units are truly independent
- **When it matters:** converting many scripts that don't depend on each other
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Commands (table); Worktrees
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/use-batch/SKILL.md`](../claude/skills/use-batch/SKILL.md) (user)

## Conflicts

- **Overlap with 010/018:** worktree (010) and delegate-and-review (018) still apply; `/batch` automates the split.
- **Parallel × quota:** each unit is an agent; 30 units spend in parallel.
- **Independence:** scripts sharing a library are not independent units.

## Open items

Run `/batch` on 5 independent scripts in a test repository.
