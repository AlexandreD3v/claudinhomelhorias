---
name: debug-config
description: >
  Official checklist to find why an instruction, rule, hook, skill or MCP
  had no effect: first whether it loaded, then whether it is well written.
when_to_use: >
  When the user says Claude ignored an instruction, or that a hook, skill,
  rule or MCP server doesn't work.
argument-hint: ""
metadata:
  destination: user
  source: "047"
  url: "https://code.claude.com/docs/en/debug-your-config"
  accessed: "2026-12-11"
  mirror-of: diagnosticar-config
---

# debug-config

Sources: [Debug your config](https://code.claude.com/docs/en/debug-your-config) and [Context window](https://code.claude.com/docs/en/context-window).

## 1. Did it load?

| Command | Shows |
| --- | --- |
| `/context` (`/context all` in fullscreen) | what fills context, by category and source |
| `/memory` | memory files per scope; auto memory folder and toggle |
| `/hooks` | active hooks |
| `/mcp` | MCP servers and status |
| `/status` | active settings sources, managed included |
| `/doctor` | invalid settings, unused extensions, duplicate subagent names, CLAUDE.md derivable from code |
| `/debug [issue]` | turns on debug logging and asks for a diagnosis |

Subdirectory CLAUDE.md loads on demand, not at start. A `paths` rule only enters when a matching file is read.

## 2. Loaded and ignored?

Adherence drops when the instruction is vague, when two files contradict each other, or when the file grew long. Rewrite it short and specific, remove the conflict, or turn it into a hook if you need a guarantee.

Return: layer checked, result, likely cause and fix.
