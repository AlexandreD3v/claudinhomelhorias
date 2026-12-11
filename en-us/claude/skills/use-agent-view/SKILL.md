---
name: use-agent-view
description: >
  Guide to agent view: claude agents, backgrounding with /bg or the left
  arrow, copying with /fork, attach and detach. Research preview.
when_to_use: >
  When the user runs several long tasks and wants to follow them in one
  place, or asks about claude agents, /bg or /fork.
argument-hint: ""
metadata:
  destination: user
  source: "059"
  url: "https://code.claude.com/docs/en/agent-view"
  accessed: "2026-12-11"
  mirror-of: usar-agent-view
---

# use-agent-view

Source: [Agent view](https://code.claude.com/docs/en/agent-view) (**partial read**; research preview).

- `claude agents` opens the dashboard: sessions running, waiting for you, done. `Esc` returns to the shell.
- `Enter` or `→` on a row attaches the session; `←` on an empty prompt detaches back to the dashboard.
- In an open session: `/bg` (or `/background`) sends it to the background; `←` on an empty prompt does the same and opens the dashboard.
- `/fork` copies the conversation into a new background session; with agent view off, it becomes a forked subagent.

Care: parallel sessions multiply usage. Version and plan requirements were not read: check the page before relying on it.
