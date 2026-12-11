---
name: use-batch
description: >
  Guide to the bundled /batch skill: when a change fits independent units,
  how to review the plan and the cost of running in parallel with worktrees.
when_to_use: >
  When the user wants to apply the same change across many independent files
  or modules at once.
argument-hint: ""
metadata:
  destination: user
  source: "058"
  url: "https://code.claude.com/docs/en/commands"
  accessed: "2026-12-11"
  mirror-of: usar-batch
---

# use-batch

Sources: [commands table](https://code.claude.com/docs/en/commands) and [worktrees](https://code.claude.com/docs/en/worktrees).

## What it does

`/batch <instruction>` researches the codebase, splits into **5 to 30 independent units** and shows the plan. Once approved, it launches one background subagent per unit, each in an isolated worktree; each implements, runs tests and opens a PR or reports. Requires a git repository (or a `WorktreeCreate` hook); outside git, v2.1.281+.

## Before approving the plan

1. Are the units independent? Files sharing a library or state are not.
2. Can each unit prove it worked (a test)?
3. Does the cost of N agents in parallel fit the quota?

Example: `/batch convert each script in src/legacy/ to SuiteScript 2.1, one per unit, with a Jest test`.
