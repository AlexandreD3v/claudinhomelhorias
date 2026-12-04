# `cline-delegate` (amElnagdy's original), optional

**Install destination:** `project` (`.claude/skills/cline-delegate/`) or `user` (`~/.claude/skills/cline-delegate/`). Optional: install only if you use the Cline CLI as the implementer.

The files are **not duplicated** in en-US: the original is already in English, so the unchanged copy lives only at [`claude/opcional/cline-delegate/`](../../../../claude/opcional/cline-delegate/) (`SKILL.md`, `references/`, `scripts/relay.mjs`, [`LICENSE`](../../../../claude/opcional/cline-delegate/LICENSE)). This README mirrors the pt-BR credit README: [`claude/opcional/cline-delegate/README.md`](../../../../claude/opcional/cline-delegate/README.md).

It is an **unchanged** copy of the `cline-delegate` skill from the [`amElnagdy/delegate-skills`](https://github.com/amElnagdy/delegate-skills/tree/master/skills/cline-delegate) repository (**MIT** license, copyright 2026 Ahmed Mohammed (amElnagdy)). Checked on 2026-12-04, at commit `70b879e291da96ec10feb1840aafdc214c45609c` of the origin repository (the skill declares `version: 0.5.0`). Source 018: [`sources/018-typingmind-cline-delegate.md`](../../../sources/018-typingmind-cline-delegate.md). Showcase page: https://www.typingmind.com/skills/amelnagdy-cline-delegate.

Sitting in `claude/opcional/`, **Claude Code does not load them as a skill** until you copy them. The README in the pt-BR folder is this repository's, not the original's.

## Install

From a checkout of this repository (`$REPO`), copy the skill files, without the README:

```bash
mkdir -p .claude/skills/cline-delegate
cp -R "$REPO/claude/opcional/cline-delegate/SKILL.md" "$REPO/claude/opcional/cline-delegate/references" "$REPO/claude/opcional/cline-delegate/scripts" "$REPO/claude/opcional/cline-delegate/LICENSE" .claude/skills/cline-delegate/
```

For the user level, use `~/.claude/skills/` instead of `.claude/skills/`. Keep `LICENSE` with it.

## Prerequisites (from the original `SKILL.md`)

- `cline` installed and authenticated: `cline auth` (interactive sign-in), or `ANTHROPIC_API_KEY` / an OpenAI-compatible base URL. `cline --version` must succeed.
- Node 18+ and git; work in the target git repository (or `--cd` pointing at it).
- **Your own API key and cost.** Cline runs on your provider account, and the orchestrator (Claude Code) keeps spending its own quota: in practice two agents spend at the same time (this repository's conclusion; the skill does not discuss cost).

## Safety notices (from the original)

- **`--auto-approve` is on by default in act mode** (the relay passes `--auto-approve true`). Commands run as your user; a malformed or malicious brief remains dangerous in act mode.
- **`--plan` is the way to run read-only**: the relay forces `--auto-approve false` and rejects `--plan --auto-approve true`. The skill recommends plan-first for anything risky, reviewing the plan, and only then dispatching in act mode.
- The relay **does not configure a sandbox**: it leaves that to the CLI environment (`--data-dir` / `CLINE_SANDBOX`). For guaranteed read-only, use `--plan`.
- The relay writes its artifacts (`brief.txt`, `events.jsonl`, `result.json`…) under the system temp dir; the brief is preserved. Keep secrets out of the brief.
- The relay never commits; the orchestrator reviews and commits.
- The `--lane` option needs the `delegate-setup` skill from the same origin repository, which is **not** in this copy; without it `--lane` fails. The basic flow (`--brief`, `--cd`, `--plan`) does not use `--lane`.

## Relation to the adapted skill

[`delegate-and-review`](../../skills/delegate-and-review/SKILL.md) adapts the pattern (brief, delegation, not trusting the self-report, reviewing and committing yourself, queues in sequence) to Claude Code subagents and worktrees, without Cline.
