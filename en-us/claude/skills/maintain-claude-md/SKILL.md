---
name: maintain-claude-md
description: >
  Guide to the official claude-md-management plugin: audit CLAUDE.md against
  code (claude-md-improver) and capture session lessons (/revise-claude-md)
  without bloating the file.
when_to_use: >
  When CLAUDE.md looks stale, the session revealed missing context, or the
  user asks about the plugin.
argument-hint: ""
metadata:
  destination: user
  source: "052"
  url: "https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-md-management"
  accessed: "2026-12-11"
  mirror-of: manter-claude-md
---

# maintain-claude-md

Source: [claude-md-management](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-md-management).

`/plugin install claude-md-management@claude-plugins-official`.

| | `claude-md-improver` (skill) | `/revise-claude-md` (command) |
| --- | --- | --- |
| For | aligning CLAUDE.md with code | capturing session lessons |
| When | periodic maintenance | end of a session that revealed context |
| How | "audit my CLAUDE.md files" | `/revise-claude-md` |

## Care

- Review the diff before accepting. Target: CLAUDE.md under ~200 lines.
- A lesson that became a fixed rule goes to `.claude/rules/` or a hook (sources 022 and 037).
