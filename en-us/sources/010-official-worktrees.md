# Source 010 — Parallel sessions with worktrees

- **URL:** https://code.claude.com/docs/en/worktrees
- **Accessed:** 2026-12-02 10:22 (America/Sao_Paulo)
- **Author / site:** Official Claude Code documentation (Anthropic). Page “Run parallel sessions with worktrees”, checked on this date. No individual author. The desktop app has its own page (“Run a session in its own worktree”); this source does not reproduce the desktop steps.
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/010-oficial-worktrees.md`](../../fontes/010-oficial-worktrees.md)

## Summary

Claude Code isolates parallel sessions in separate git worktrees so file edits do not collide: one session can build a feature while another fixes a bug. The command is `claude --worktree` (short `-w`) with a name; by default the worktree is created at `.claude/worktrees/<name>/` at the repository root, on a new branch `worktree-<name>`. If you omit the name, Claude generates one (official example: `bright-running-fox`). This is distinct from source 005: there the handoff is sequential, in the same folder (`AGENTS.md`, `HANDOFF.md`, one agent at a time); here each Claude Code session has its own copy of the files and its own branch. Worktrees isolate file edits; subagents split work up inside one session; the official docs point to “Run agents in parallel” to compare the approaches.

## What was read

- The canonical page [Run parallel sessions with worktrees](https://code.claude.com/docs/en/worktrees), collected on 2 December 2026 (start, cleanup, resume, isolation, subagents, customization, what is shared, manual git use, and official limits).
- Desktop-app steps and full `WorktreeCreate` / `WorktreeRemove` hook examples were not copied (the page itself points to those sections).

## Actionable insights

### Insight 1 — Start isolated parallel sessions with `--worktree`

- **Action:** in a git repository, run `claude --worktree feature-auth` (or `-w`). For a second isolated session, repeat with a different name in another terminal. Interactive runs require workspace trust: if you have not run Claude in the directory before, run `claude` once and accept the trust dialog, or `--worktree` exits with an error asking you to. Non-interactive runs with `-p` skip the trust check (`claude -p --worktree`). Official tip: add `.claude/worktrees/` to `.gitignore` so worktree contents do not appear as untracked files in the main checkout. A worktree is a fresh checkout: install dependencies / run setup there. Gitignored files (`.env`) are not present automatically; a `.worktreeinclude` at the project root (`.gitignore` syntax) copies only files that are also gitignored. Mid-session, ask Claude to “work in a worktree”: it uses the `EnterWorktree` tool. A path outside `.claude/worktrees/` asks for approval first; an `EnterWorktree` permission rule or “don’t ask again” does not suppress that prompt — only `bypassPermissions` does. If `permissions.blockWritesOutsideWorkingDirectories` is on, the `EnterWorktree` / `ExitWorktree` tools are removed; the docs say to start with `claude --worktree`, and for background sessions `claude --bg --worktree`, `worktree.bgIsolation` `"none"`, or `git worktree add` under the start directory.
- **When it matters:** two Claude Code sessions editing the same project at the same time.
- **Artifact type:** skill
- **Install destination:** user
- **Source section:** “Start Claude in a worktree”, “Set up the worktree environment”, “Enter a worktree during a session”
- **Checked against official docs:** yes — the worktrees page itself

### Insight 2 — Cleanup, resume, isolation, and subagents

- **Action:** when you exit an interactive session in a worktree Claude created with git, Claude checks for changes, untracked files, submodule work, and new commits. Gitignored files (`.env`) **do not count**: copy out what you need before exiting, or you can lose them. A clean worktree and an unnamed session: Claude removes the worktree and its branch automatically; a named session prompts first. If there is work, it asks whether to keep or remove (removing deletes the directory, the branch, and the work). With `-p` there is no exit prompt and Claude does not clean up; the lock stays until a later sweep; to remove one, run `git worktree remove`, and if git refuses because of a lock, `git worktree unlock` first. To return to a worktree you kept, from the main checkout: `claude --worktree <name> --resume <session-id>`, using the session ID printed on exit; for the name, type the folder name under `.claude/worktrees/`, with `/` in place of any `+`. An isolated session (started with `--worktree` but not `--tmux`, or moved with `EnterWorktree`) blocks edits in the main checkout, commands whose working directory resolves to the main checkout, and git redirects into the main checkout; a `cp` or shell redirect that writes into the main checkout is **not** refused by those checks. Subagents can run in their own worktree: ask Claude to “use worktrees for your agents”, or add `isolation: worktree` to the frontmatter in `.claude/agents/`. A periodic sweep removes subagent and background-session worktrees older than `cleanupPeriodDays` when they hold no work (gitignored files again do not count). The skill also records what is shared with the main checkout (`.git`, project plugins, “don’t ask again” Bash approvals in the main `.claude/settings.local.json`, read-through of the main checkout’s skills when the worktree has no `.claude/skills`, v2.1.277+).
- **When it matters:** exiting, resuming, running `-p`, isolating subagents, or understanding why an edit in the main checkout was refused.
- **Artifact type:** skill
- **Install destination:** user
- **Source section:** “Clean up worktrees”, “Resume a worktree session”, “How Claude Code enforces isolation”, “Isolate subagents with worktrees”
- **Checked against official docs:** yes

## Out of scope for this batch

- Desktop-app steps (the official docs point to “Run a session in its own worktree”).
- Full `WorktreeCreate` / `WorktreeRemove` hook examples and non-git VCS (only the limit: `--worktree` requires a git repository, or a hook that replaces the git logic).
- Advanced customization beyond the essentials (`worktree.baseRef` `"fresh"` / `"head"`, PRs with `claude --worktree "#1234"`, reusing the same name) — the skill mentions the essentials and sends the detail to the official page.

## Artifacts produced

- `en-us/claude/skills/use-worktree/SKILL.md` — destination: `user` (`~/.claude/skills/use-worktree/`) — `claude --worktree` / `-w`, cleanup, resume, isolation, subagents and how this differs from source 005 (sequential handoff). US English mirror of `usar-worktree`.

## Conflicts between sources

- **Source 005 versus source 010.** 005 describes a sequential handoff in the same folder: `AGENTS.md`, `HANDOFF.md`, `DECISIONS.md`, one agent at a time in the same checkout. 010 describes parallel Claude Code sessions, each in its own worktree and branch, so file edits do not collide. They do not replace each other. The handoff is for when agents (or sessions) take turns in the same checkout; the worktree is for when two sessions edit at the same time. The official docs also separate a third path: subagents isolate work **inside** one session; they can use their own worktree (`isolation: worktree`).
- Nothing on this official page contradicts sources 007–009 (cache, `/clear`, `/rewind`).

## Pending

- **Not yet tested in Claude Code** (there is no Claude Code in this session). Remains `parcial`. To close it: in a test git repository, run `claude` once (trust), then `claude --worktree teste-010` and confirm `.claude/worktrees/teste-010/` and the branch `worktree-teste-010`; in a second session, a different name; edit a file in only one worktree and check that the main checkout and the other worktree did not change; on exit, watch the cleanup prompt (named session); resume with the session ID printed on exit.
