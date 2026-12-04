# Source 018 — Cline Delegate (orchestrator–implementer pattern)

- **URL:** https://www.typingmind.com/skills/amelnagdy-cline-delegate
- **Accessed:** 2026-12-04 09:03 (America/Sao_Paulo)
- **Author / site:** TypingMind showcase page for amElnagdy's `cline-delegate` skill. Original skill at [https://github.com/amElnagdy/delegate-skills/tree/master/skills/cline-delegate](https://github.com/amElnagdy/delegate-skills/tree/master/skills/cline-delegate) (repository `amElnagdy/delegate-skills`, MIT license, copyright 2026 Ahmed Mohammed (amElnagdy)), read with `git clone --depth 1` at commit `70b879e291da96ec10feb1840aafdc214c45609c`: `SKILL.md`, `references/writing-the-brief.md`, `dispatch-and-poll.md`, `review-and-land.md`, `multi-task-queues.md` and `scripts/relay.mjs`.
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/018-typingmind-cline-delegate.md`](../../fontes/018-typingmind-cline-delegate.md)

## Summary

The skill makes the agent act as **orchestrator**: it delegates a bounded coding task to a separate implementer (the Cline CLI, through a `relay.mjs` script), reviews the diff and commits it itself. The loop has five steps: a brief that stands on its own (goal, current state, what to change, what not to touch, real checks, report contract), dispatch, wait, **review without trusting the self-report** (re-run the checks and read the diff) and a commit by the orchestrator. For queues, it runs in sequence, one commit per task, carrying constraints from one task to the next. The pattern does not depend on Cline; what is specific to it is the relay, the flags and auto-approval.

## What was read

- The TypingMind page (description, installation, the displayed `SKILL.md`, bundled files, license).
- The original repository: `SKILL.md`, the four references, and the header and flags of `relay.mjs`. Also the official [subagents](https://code.claude.com/docs/en/sub-agents) docs so as to state only documented Claude Code features (the worktrees one is source 010's).

## Alexandre's decision

Adapt the pattern **and** include the original Cline skill as optional.

## Actionable insights

### Insight 1 — Delegate with a self-sufficient brief and review without trusting the report

- **Action:** use the adapted skill `delegar-e-revisar` (mirror `delegate-and-review`): a block-structured brief (`brief-template.md`), delegation to a Claude Code subagent (optionally with `isolation: worktree`) or to a separate session in a worktree, review with the checks re-run and the diff read, a commit by the orchestrator and queues in sequence. Every point of the original was kept; the implementer is no longer Cline.
- **When it matters:** delegating a bounded implementation while keeping the review with you.
- **Artifact type:** skill
- **Install destination:** user
- **Source section:** `SKILL.md` (“The loop”), `writing-the-brief.md`, `review-and-land.md`, `multi-task-queues.md`
- **Checked against official docs:** yes, for the Claude Code features cited (subagents: own context, an ordinary subagent starts fresh, `isolation: worktree`, background; worktrees in source 010). The pattern itself is the original's, not the official docs'.

### Insight 2 — The original Cline skill, optional

- **Action:** whoever uses the Cline CLI installs the unchanged copy from `claude/opcional/cline-delegate/` (`SKILL.md`, `references/`, `scripts/relay.mjs`, `LICENSE`). The credit README gives destination, prerequisites and warnings (`--auto-approve` on by default in act mode; `--plan` is read-only).
- **When it matters:** the Cline CLI is the desired implementer.
- **Artifact type:** third-party skill (faithful copy, MIT)
- **Install destination:** project or user
- **Source section:** the original skill's whole repository folder
- **Checked against official docs:** not applicable (third party); `cmp` confirms the files are identical to the origin repository's.

## Convention for third-party material

The repository had no convention for a faithful copy of third-party work. Choice: `claude/opcional/<name>/` with the original files **intact**, plus the original `LICENSE` and a credit `README.md` (destination, prerequisites, warnings) in that folder; the mirror `en-us/claude/opcional/<name>/README.md` only carries the same README in English and points to the original files (already in English), without duplicating them. `opcional/` is not read by Claude Code: nothing applies until the manual copy.

## Artifacts produced

- `claude/skills/delegar-e-revisar/SKILL.md` and `modelo-brief.md` — destination: `usuario` (`~/.claude/skills/delegar-e-revisar/`).
- en-US mirror: `en-us/claude/skills/delegate-and-review/SKILL.md` and `brief-template.md` (`mirror-of: delegar-e-revisar`).
- `claude/opcional/cline-delegate/` — unchanged copy of the original + MIT `LICENSE` + `README.md` — destination: `project` or `user`, optional.
- `en-us/claude/opcional/cline-delegate/README.md` — README mirror, pointing to the originals.

## Conflicts between sources

- **Source 005 versus source 018.** 005: a sequential handoff in the same folder between agents that take turns, with a note written by the one leaving. 018: the orchestrator writes the brief, delegates and stays as reviewer. They do not replace each other.
- **Source 010 and source 018.** 010 provides the isolation (worktrees and `isolation: worktree`); 018 provides the delegate-and-review process on top of it.
- **Source 017 and source 018.** Reviewing the diff can use 017's agentic review and informal proof for logic bugs.
- **Original versus official Claude Code docs.** The original is not about Claude Code; the adaptation uses only what the official docs describe. One point to check in your version: the docs say a subagent launched from the main conversation starts in the background by default (and how to ask it to wait); the original assumes a relay that blocks until done.

## Open items

- **Not yet tested in Claude Code**, nor the Cline CLI one (there is no `cline` in this session). To close the adapted skill: on a small test task, write the brief from the template, delegate to a subagent, and check that Claude re-runs the checks and reads the diff before committing. For the optional one: install with `cline` authenticated and run `--plan` first.
