---
name: manage-sessions
description: >
  Guide to sessions: --continue, --resume by name, ID or path, --from-pr,
  /recap and /btw to ask without polluting the conversation.
when_to_use: >
  When the user wants to resume a conversation, find a PR's session,
  summarize the session or ask a side question.
argument-hint: ""
metadata:
  destination: user
  source: "060"
  url: "https://code.claude.com/docs/en/sessions"
  accessed: "2026-12-11"
  mirror-of: gerenciar-sessoes
---

# manage-sessions

Sources: [Sessions](https://code.claude.com/docs/en/sessions) and [commands table](https://code.claude.com/docs/en/commands).

| Command | Does |
| --- | --- |
| `claude --continue` | reopens the directory's most recent session |
| `claude --resume` | opens the session picker |
| `claude --resume <name\|id\|.jsonl path>` | resumes directly |
| `claude --from-pr <number>` | picker filtered to sessions linked to the PR |
| `/recap` | one-line session summary |
| `/btw <question>` | side question that stays out of the conversation |

When resuming from a terminal without `-p`, the session's permission mode comes back (with exceptions listed on the page). For compact state across days, combine with `HANDOFF.md` (sources 005 and 036).
