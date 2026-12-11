---
name: use-security-guidance
description: >
  Guide to the official security-guidance plugin: what it checks,
  requirements (Python, git, pip and network on first run), install and
  cost.
when_to_use: >
  When the user wants Claude to review the security of its own changes, or
  asks about the security-guidance plugin.
argument-hint: ""
metadata:
  destination: user
  source: "050"
  url: "https://code.claude.com/docs/en/security-guidance"
  accessed: "2026-12-11"
  mirror-of: usar-security-guidance
---

# use-security-guidance

Sources: [Security guidance](https://code.claude.com/docs/en/security-guidance) and [plugin](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/security-guidance).

## Install

`/plugin install security-guidance@claude-plugins-official` (in a terminal session). Once installed, it runs on its own.

## Requirements

- Python 3.7+ on `PATH`; commit review needs 3.10+.
- A git repository (end-of-turn and commit reviews diff against git; outside one, only the per-edit check).
- First run: creates a venv in `~/.claude/security/` and installs the Claude Agent SDK with pip (network).

## What it does

- Per edit: dangerous patterns (e.g. `innerHTML =`, `document.write`, unsafe deserialization).
- End of each turn: a background model review of what the turn changed.
- Commit: a commit review.

## Cost and care

The per-turn review uses tokens. It does not replace human review or the team's static analysis.
