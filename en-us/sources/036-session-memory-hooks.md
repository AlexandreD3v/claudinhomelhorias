# Source 036 — Deterministic session memory with SessionStart and PreCompact hooks

- **URL:** https://code.claude.com/docs/en/hooks
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial de hooks do Claude Code
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/036-hooks-memoria-de-sessao.md`](../../fontes/036-hooks-memoria-de-sessao.md)

## Summary

Sources 005 and 007 depend on Claude remembering to read HANDOFF.md and follow the CLAUDE.md compaction instructions. The hooks docs give two guarantees: `SessionStart` with matcher `resume|compact` can inject text via `additionalContext` (up to 10,000 characters), and `PreCompact` stdout becomes summary instructions. Two hooks do that.

## What was read

- [Hooks](https://code.claude.com/docs/en/hooks): `SessionStart` matchers (`startup`, `resume`, `clear`, `compact`, `fork`); `hookSpecificOutput.additionalContext` JSON, 10,000-character cap; `SessionStart` doesn't block.
- Same page: `PreCompact` with exit 0 uses stdout as compaction instructions; exit 2 would block (not used).

## Actionable insights

### Insight 1 — reinject state without relying on memory

- **Action:** install both hooks and keep a short HANDOFF.md
- **When it matters:** long sessions, `/resume`, compaction
- **Artifact type:** hooks + settings block
- **Install destination:** project
- **Source section:** Hooks › SessionStart, PreCompact
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/hooks/reinject-handoff.sh`](../claude/hooks/reinject-handoff.sh), [`precompact-instructions.sh`](../claude/hooks/precompact-instructions.sh) + [`session-memory-block.json`](../claude/hooks/session-memory-block.json) (project; tested with simulated JSON)

## Conflicts

- **Evolution of 005/007:** 005 (handoff) and 007 (compaction section in CLAUDE.md) still apply; the hooks guarantee the text arrives, not that Claude obeys it.
- **Whole file × summary:** the 10,000-character cap requires a short HANDOFF.md; the hook cuts at 9,000.

## Open items

Test `/resume` and `/compact` in a real session and check the context shows up.
