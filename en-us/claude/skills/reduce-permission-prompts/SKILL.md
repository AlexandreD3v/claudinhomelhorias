---
name: reduce-permission-prompts
description: >
  Guide to /fewer-permission-prompts (allowlist of repeated reads) and
  /update-config (edit settings on request), with item-by-item review.
when_to_use: >
  When the user complains about repeated permission prompts or wants to
  change settings without hand-editing JSON.
argument-hint: ""
metadata:
  destination: user
  source: "054"
  url: "https://code.claude.com/docs/en/commands"
  accessed: "2026-12-11"
  mirror-of: reduzir-prompts-permissao
---

# reduce-permission-prompts

Source: [commands table](https://code.claude.com/docs/en/commands).

## /fewer-permission-prompts

Bundled skill: scans your transcripts for common **read-only** Bash and MCP calls and adds a prioritized allowlist to the project `.claude/settings.json`.

## /update-config [request]

Bundled skill: describe the change (allow a command, an environment variable, a hook) and Claude edits the right `settings.json`. For theme and model, use `/config`.

## Required review

1. Read the settings diff before accepting.
2. Remove from the allowlist anything that writes, deletes or reaches the network.
3. Keep existing `deny` rules (source 012); deny beats allow.
