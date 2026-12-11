---
name: choose-permission-mode
description: >
  Guide to choose the permission mode (default, acceptEdits, plan, auto,
  dontAsk, bypassPermissions) and configure Auto mode with
  autoMode.environment.
when_to_use: >
  When the user wants fewer prompts, asks about Auto mode, plan mode or
  bypass, or the classifier blocks something in the company environment.
argument-hint: ""
metadata:
  destination: user
  source: "055"
  url: "https://code.claude.com/docs/en/permission-modes"
  accessed: "2026-12-11"
  mirror-of: escolher-modo-permissao
---

# choose-permission-mode

Sources: [Permission modes](https://code.claude.com/docs/en/permission-modes), [Auto mode config](https://code.claude.com/docs/en/auto-mode-config), [billing](https://code.claude.com/docs/en/auto-mode-classifier-billing).

## Modes

| Mode | Runs without asking | For |
| --- | --- | --- |
| `default` (`manual`) | reads in the directory and no-approval actions | sensitive work |
| `acceptEdits` | reads, edits and common file commands | iterating on code you review |
| `plan` | reads (plus classifier-approved commands if auto is available) | exploring before changing |
| `auto` | what the classifier approves | fewer prompts |
| `dontAsk` | reads and pre-approved tools; everything else is denied | restricted automation |
| `bypassPermissions` | almost everything | isolated container or VM only |

Switch with Shift+Tab. Per-machine default: `permissions.defaultMode` in `~/.claude/settings.json`. `auto` and `bypassPermissions` do **not** apply in project settings. Deny rules apply in every mode.

## Auto mode

- By default it trusts only the working directory and the repository remotes.
- Add trusted infrastructure in `autoMode.environment` (user: `~/.claude/settings.json`) or generate it with `/auto-mode-setup`.
- Classifier requests count as token usage.
