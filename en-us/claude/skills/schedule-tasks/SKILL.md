---
name: schedule-tasks
description: >
  Guide to repeat or schedule prompts: /loop within the session, Desktop
  tasks and cloud scheduled tasks (schedule, API, GitHub), with limits and
  how to cancel.
when_to_use: >
  When the user wants to watch something on an interval, an in-session
  reminder, or a recurring task that runs without their machine.
argument-hint: ""
metadata:
  destination: user
  source: "056"
  url: "https://code.claude.com/docs/en/scheduled-tasks"
  accessed: "2026-12-11"
  mirror-of: agendar-tarefas
---

# schedule-tasks

Sources: [Scheduled tasks](https://code.claude.com/docs/en/scheduled-tasks) and [cloud scheduled tasks](https://code.claude.com/docs/en/routines).

| | Cloud | Desktop | `/loop` |
| --- | --- | --- | --- |
| Runs without your machine | yes | no | no |
| Local files | no | yes | yes |
| Lasts | until deleted | until deleted | the session; recurring expires in 30 days |

## /loop

- `/loop 5m <prompt>` repeats the prompt; `--resume`/`--continue` restores unexpired tasks.
- To stop, ask Claude ("cancel the build loop"); `Esc` and `Ctrl+C` don't stop it.
- A recurring task expires 30 days after creation (before v2.1.330, 7 days).

## Cloud (formerly "routines")

A saved configuration (prompt, repositories, connectors) that runs on Anthropic infrastructure on a schedule, API call or GitHub event. **Research preview:** behavior and limits may change. On Team/Enterprise, an Owner turns it on in Organization settings › Capabilities.
