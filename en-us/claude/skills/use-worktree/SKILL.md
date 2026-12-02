---
name: use-worktree
description: >
  Starts isolated parallel Claude Code sessions with claude --worktree
  (short -w), defaulting to .claude/worktrees/<name>/ and branch
  worktree-<name>. Covers cleanup, resume, isolation, subagents with
  isolation: worktree, and how this differs from the sequential handoff
  in source 005. Use when running two sessions in the same repository
  at the same time.
when_to_use: >
  The user wants parallel Claude Code sessions without colliding file
  edits, to start or resume a worktree, to isolate subagents, or asks
  whether this replaces the sequential same-folder handoff (source 005).
argument-hint: ""
metadata:
  destination: user
  source: "010"
  url: "https://code.claude.com/docs/en/worktrees"
  accessed: "2026-12-02"
  mirror-of: usar-worktree
---

# use-worktree

**Install destination:** `user` (`~/.claude/skills/use-worktree/`). Not installed in the project.

Skill from this repository (source 010). The Claude Code commands remain `claude --worktree` / `-w`, not `/use-worktree`. Detail and edge cases: [Run parallel sessions with worktrees](https://code.claude.com/docs/en/worktrees).

## How to start

In a git repository:

```bash
claude --worktree feature-auth
# equivalent: claude -w feature-auth
```

Official default: the worktree is created at `.claude/worktrees/<name>/` at the repository root, on a new branch `worktree-<name>`. The example above creates `.claude/worktrees/feature-auth/` on branch `worktree-feature-auth`. If you omit the name, Claude generates one (official example: `bright-running-fox`). For a second isolated session, run the command again with a different name in another terminal.

Interactive runs require workspace trust: if you have not run Claude in the directory before, run `claude` once and accept the trust dialog, or `--worktree` exits with an error asking you to. Non-interactive runs with `-p` skip the trust check: `claude -p --worktree`.

`--worktree` only works in a git checkout (unless a `WorktreeCreate` hook replaces the git logic). Official error: `Can only use --worktree in a git repository`.

Official tip: add `.claude/worktrees/` to `.gitignore` so worktree contents do not appear as untracked files in the main checkout.

A worktree is a fresh checkout. Install dependencies / run setup there (ask Claude or do it yourself). Gitignored files (`.env`, `.env.local`) are not present automatically. To copy them, add a `.worktreeinclude` at the project root, using `.gitignore` syntax; only files that match a pattern **and** are gitignored are copied (tracked files are never duplicated). Official example:

```text
.env
.env.local
config/secrets.json
```

This applies to every worktree Claude Code creates with git (`--worktree`, subagent worktrees, and parallel sessions in the desktop app). With a `WorktreeCreate` hook, copy the files inside the hook.

## Mid-session

Ask Claude to “work in a worktree”: it creates one with the `EnterWorktree` tool. Once inside, it can switch to another under `.claude/worktrees/`; the previous one stays on disk. A path outside that directory asks for approval first. An `EnterWorktree` permission rule or “don’t ask again” does **not** suppress that prompt; only `bypassPermissions` mode does.

If `permissions.blockWritesOutsideWorkingDirectories` is on, the `EnterWorktree` and `ExitWorktree` tools are removed or calls to them are refused. The official docs say: start with `claude --worktree`; for background sessions, `claude --bg --worktree`, or set `worktree.bgIsolation` to `"none"`, or `git worktree add` under the start directory.

In hooks, `${CLAUDE_PROJECT_DIR}` stays at the original project root; the hook JSON `cwd` field is the worktree root.

## Cleanup

When you exit an interactive session in a worktree Claude created with git, Claude checks for changes, untracked files, uncommitted work in checked-out submodules, and new commits.

- Gitignored files (`.env`) **do not count**. Copy out what you need before exiting, or you can lose them.
- Another session is in the worktree: the worktree and branch stay even if you choose removal. Follow the `Worktree kept at` message.
- The worktree is clean and the session is unnamed: Claude removes the worktree and its branch automatically. A named session prompts first so you can keep it for later.
- The worktree has work: Claude asks whether to keep or remove it. Keeping preserves the directory and branch. Removing deletes the directory, the branch, and the work in them.
- Another branch is checked out (with commits past the worktree’s starting commit): Claude prompts; either answer keeps that other branch and its commits. Removing deletes the worktree directory and the branch Claude created with it.
- The worktree’s state can’t be verified: Claude prompts rather than removing it automatically.

Non-interactive runs with `-p` have no exit prompt: Claude does not clean up, and the lock stays until a later stale-lock sweep. To remove one, run `git worktree remove`; if git refuses because the worktree is locked, run `git worktree unlock` first.

On Windows, removing a worktree does not delete files outside it; if a folder inside the worktree is a link (NTFS junction or directory symlink), Claude Code deletes only the link.

A periodic sweep (`cleanupPeriodDays`) can remove subagent and background-session worktrees once they are older than the setting and hold no work (gitignored files again do not count). The sweep leaves a worktree you created with `git worktree add` outside `.claude/worktrees/`. To clean up one the sweep keeps, run `git worktree remove` (add `--force` if there are uncommitted changes or untracked files); if it is locked, `git worktree unlock` first. The sweep releases a lock Claude Code set when that session’s process has exited; it never releases a lock you set yourself with `git worktree lock`.

## Resume

To return to a worktree you kept, from the main checkout, use the session ID printed on exit and the folder name under `.claude/worktrees/` (replace any `+` with `/`):

```bash
claude --worktree <name> --resume <session-id>
```

When you resume a session that ended isolated in its worktree and that you didn’t exit, Claude Code returns the session to that worktree. `--fork-session` starts in the directory you launched from and leaves the original session’s worktree untouched. If the worktree directory no longer exists, Claude Code resumes in the directory you launched from, tells you the worktree is gone, and clears the session’s worktree binding.

## Isolation

A session becomes isolated when you start it with `--worktree` but **not** `--tmux`, or when Claude moves it with `EnterWorktree`. The same checks cover every subagent spawned from the isolated session (and subagents in their own worktree). Four official checks:

- File edits that target a path in the main checkout (`Edit`, `Write`, `NotebookEdit`) are blocked.
- A Bash, PowerShell, or Monitor command whose working directory resolves to the main checkout, or whose working directory can’t be verified, is blocked.
- Git redirects into the main checkout (`git -C`, `--git-dir`, `GIT_DIR` / `GIT_WORK_TREE`, or a `cd` into the main checkout before git) are blocked.
- Command shape: if the text doesn’t let Claude Code verify that any git stays inside the worktree (a name computed at runtime, unparsable syntax, an expansion that could run something else), the command is blocked. You can’t turn this check off.

These checks do not track which files a shell command writes: a `cp` or shell redirect that writes into the main checkout is **not** refused by them; it is treated like any other shell command under your permissions and sandboxing.

## Subagents with a worktree

Ask Claude to “use worktrees for your agents”, or in a custom subagent’s frontmatter under `.claude/agents/`:

```markdown
---
name: refactorer
description: Applies mechanical refactors across many files
isolation: worktree
---
```

Subagent worktrees use the same base branch as `--worktree` (the repository’s default branch unless `worktree.baseRef` is `"head"`). The instruction files a subagent starts with come from the main conversation, not from its worktree; when that worktree is in the default location, the subagent also doesn’t load the `CLAUDE.md` or `.claude/rules/` at the worktree root.

## What is shared with the main checkout

`.git` is shared. “Don’t ask again” Bash approvals go to the main checkout’s `.claude/settings.local.json` and apply everywhere (with the exceptions the docs list, including some Windows cases). Project-scope plugins come from the main checkout. Untracked skills, agents, and commands: when the worktree has no `.claude/skills` directory at its root, Claude Code loads the main checkout’s project skills (skills read-through needs v2.1.277+); in a worktree with its own `.claude/skills`, only that copy loads.

Default base for new worktrees: the remote default branch (`worktree.baseRef` `"fresh"`). `"head"` branches from your current local `HEAD`. You can’t set `baseRef` to a branch name; to start from an existing branch, create the worktree with git. PR/MR: `claude --worktree "#1234"` (quote it so the shell doesn’t treat `#` as a comment). Reusing the same name reopens the existing worktree (the docs describe when it is reopened at its old tip or reset).

## Don’t confuse this with source 005

Source 005 is a **sequential** handoff in the same folder (`AGENTS.md`, `HANDOFF.md`, one agent at a time). This skill is **parallel** isolated sessions, each in its own worktree and branch. They do not replace each other. Subagents (with or without `isolation: worktree`) isolate work inside one session; worktrees isolate file edits across sessions. The official docs compare the approaches in “Run agents in parallel”.

The desktop app has its own page (“Run a session in its own worktree”); this skill does not reproduce those steps.
