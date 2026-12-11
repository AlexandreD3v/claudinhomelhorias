# Source 039 — Conversion reviewer subagent that learns across sessions (memory: project)

- **URL:** https://code.claude.com/docs/en/sub-agents
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial de subagentes do Claude Code (campo memory)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/039-subagente-memoria-de-projeto.md`](../../fontes/039-subagente-memoria-de-projeto.md)

## Summary

The `memory` field gives the subagent a persistent directory; `project` (the docs' recommended scope) writes to `.claude/agent-memory/<name>/` and can go into git. The conversion reviewer reads memory first and records new patterns after. The docs warn: with memory on, the subagent gets Read, Write and Edit, which work outside the memory directory.

## What was read

- [Subagents › persistent memory](https://code.claude.com/docs/en/sub-agents): scopes `user`, `project`, `local`; first 200 lines or 25 KB of `MEMORY.md`; Read/Write/Edit added; no effect without auto memory.

## Actionable insights

### Insight 1 — a reviewer that accumulates codebase patterns

- **Action:** install the subagent and version `.claude/agent-memory/`
- **When it matters:** long conversions across sessions
- **Artifact type:** subagent
- **Install destination:** user (agent); project (memory)
- **Source section:** Sub-agents › Enable persistent memory
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/agents/conversion-reviewer-memory.md`](../claude/agents/conversion-reviewer-memory.md) (user)

## Conflicts

- **Memory × read-only:** the 027 reviewer is read-only; with `memory`, the docs add Write and Edit, which work outside the memory directory. Removing them with `disallowedTools` would also cut memory writes. "Only write in memory" is an instruction, not a guarantee.
- **Auto memory off:** without it the field does nothing (source 013).
- **Memory × rule:** the subagent decides what to record; a fixed rule goes into `rules/` or a hook (source 022).

## Open items

Test whether the subagent respects "only write in memory"; if not, use the 027 reviewer and take notes by hand.
