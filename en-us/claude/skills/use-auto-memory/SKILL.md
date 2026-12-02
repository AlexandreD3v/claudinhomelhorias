---
name: use-auto-memory
description: >
  Explains Claude Code auto memory: what Claude notes on its own in
  ~/.claude/projects/<project>/memory/ (MEMORY.md + topic files), the load
  limit (200 lines or 25 KB), how to review and toggle it in /memory, and
  when to use CLAUDE.md, a hook or HANDOFF.md instead. Use when reviewing,
  cleaning up or turning off automatic memory.
when_to_use: >
  The user asks what Claude remembered on its own, wants to review or delete
  memories, turn auto memory off for a project, or decide between auto
  memory, CLAUDE.md, a hook and HANDOFF.md.
argument-hint: ""
metadata:
  destination: user
  source: "013"
  url: "https://code.claude.com/docs/en/memory"
  accessed: "2026-12-02"
  mirror-of: usar-auto-memory
---

# use-auto-memory

**Install destination:** `user` (`~/.claude/skills/use-auto-memory/`).

Skill from this repository (source 013). Detail: [How Claude remembers your project](https://code.claude.com/docs/en/memory).

## What it is

You write `CLAUDE.md`; Claude writes auto memory. As it works, it saves notes with a `type` in the frontmatter: `user` (role, preferences), `feedback` (corrections, confirmed approaches), `project` (ongoing work, deadlines, decisions not derivable from the code or git) and `reference` (where to find information outside the project). It skips what it can derive from the code and what `CLAUDE.md` already says. It does not save something every session.

## Where it lives and what loads

- `~/.claude/projects/<project>/memory/`: `MEMORY.md` (index, one line per memory) + one file per topic. `<project>` comes from the git repository: worktrees and subdirectories of the same repo share one folder. Outside git, the project root.
- At session start the first **200 lines or 25 KB** of `MEMORY.md` load (whichever comes first). Anything past that is dropped on the next load; Claude Code reminds Claude to shorten it. Topic files are read on demand.
- Machine-local; not shared across machines or cloud. The `cleanupPeriodDays` sweep does not delete memory.
- `autoMemoryDirectory` (absolute path or `~/`) changes the location.
- The main conversation's auto memory is not loaded into subagents (except a fork).

## Review, turn on, turn off

- `/memory` lists `CLAUDE.md`, `CLAUDE.local.md` and memories, opens the auto memory folder and has the toggle (saves `autoMemoryEnabled` to `~/.claude/settings.json`).
- On by default in local sessions.
- One project only: `{ "autoMemoryEnabled": false }` in that project's settings. By variable: `CLAUDE_CODE_DISABLE_AUTO_MEMORY=1`.
- A background session, or one started by another Claude Code session, can turn it off but not back on; turn it back on in a session started directly in your terminal.
- The files are markdown: edit or delete freely.
- “Remember that…” goes to auto memory; to put it in `CLAUDE.md`, ask “add this to CLAUDE.md”.

## When to use something else

- **A rule that always applies:** `CLAUDE.md` (source 004). Keep `MEMORY.md` short.
- **Blocking an action:** the docs are clear: memory and `CLAUDE.md` are context, not configuration. Use a `PreToolUse` hook (source 011) or `permissions.deny` (source 012).
- **Handing work to another agent:** `HANDOFF.md` (source 005) is a manual, shared note; auto memory belongs to Claude, local to the machine.
- **Claude app:** the app's memory (sources 014 and 015) is a different feature.
