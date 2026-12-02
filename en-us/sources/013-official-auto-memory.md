# Source 013 — Claude Code auto memory

- **URL:** https://code.claude.com/docs/en/memory
- **Accessed:** 2026-12-02 14:17 (America/Sao_Paulo)
- **Author / site:** Official Claude Code docs (Anthropic). Page “How Claude remembers your project”, sections “CLAUDE.md vs auto memory”, “Auto memory” and “View and edit with `/memory`”. No individual author.
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/013-oficial-auto-memory.md`](../../fontes/013-oficial-auto-memory.md)

## Summary

Auto memory lets Claude note corrections and preferences across sessions on its own, without bloating `CLAUDE.md`. It lives in `~/.claude/projects/<project>/memory/` (`MEMORY.md` + topics), per repository and shared across worktrees. The first 200 lines or 25 KB of `MEMORY.md` load. On by default in local sessions; the toggle is in `/memory` (`autoMemoryEnabled`). The docs say `CLAUDE.md` and auto memory are context, not enforced configuration: to block, a `PreToolUse` hook.

## What was read

- [How Claude remembers your project](https://code.claude.com/docs/en/memory): CLAUDE.md vs auto memory table, “Auto memory” (types, toggle, location, how it works, audit), `/memory` and “I don't know what auto memory saved”.

## Actionable insights

### Insight 1 — Let Claude take notes and review them in `/memory`

- **Action:** keep it on; from time to time open `/memory` → auto memory folder and delete or fix stale notes. Keep `MEMORY.md` within the limit (200 lines / 25 KB). For a project where you want no memory: `autoMemoryEnabled: false` in the project settings.
- **When it matters:** corrections you repeat every session.
- **Artifact type:** skill
- **Install destination:** user
- **Source section:** “Auto memory”, “View and edit with `/memory`”
- **Checked against official docs:** yes

## Artifacts produced

- `en-us/claude/skills/use-auto-memory/SKILL.md` — destination: `user` (`~/.claude/skills/use-auto-memory/`). US English mirror of `usar-auto-memory`.

## Conflicts between sources

- **004, 005 and 013.** No official conflict. The docs separate: you write `CLAUDE.md` (004, stable instructions); Claude writes auto memory. The 005 `HANDOFF.md` is a manual note between agents, versionable; auto memory is machine-local.
- **Claude app memory (014, 015).** A different feature; do not mix them.

## Open items

- **Not yet tested in Claude Code.** To close it: in a session say “remember that this project uses pnpm”; something like “Saved 1 memory” should appear; open `/memory` → auto memory folder and see the file; in a new session ask which package manager to use.
