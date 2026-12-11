---
name: measure-skill-cost
description: >
  Guide to measure skills' context cost and usage (/skill-doctor), usage
  report (/insights) and statistics (/stats), to decide what to turn off.
when_to_use: >
  When the user has many skills installed, wants to know what weighs on
  context, or asks about /skill-doctor or /insights.
argument-hint: ""
metadata:
  destination: user
  source: "061"
  url: "https://code.claude.com/docs/en/commands"
  accessed: "2026-12-11"
  mirror-of: medir-custo-de-skills
---

# measure-skill-cost

Source: [commands table](https://code.claude.com/docs/en/commands) (**partial read**).

| Command | Shows | Requirement |
| --- | --- | --- |
| `/skill-doctor` | context cost and usage frequency of each skill | v2.1.252+ and feature-flag fetching |
| `/insights` | HTML report of recent sessions on this machine | not in cloud sessions |
| `/stats` | Stats tab of `/usage` | — |

`session-report` plugin (official marketplace): only the description was read; the README returned 404. Don't recommend installing it unread.

## How to decide

1. Run `/skill-doctor` with the full package.
2. Expensive, rarely used skill: turn it off or switch to `disable-model-invocation: true`.
3. Repeat after installing new sources.
