# Source 056 — /loop and scheduled tasks: session, desktop and cloud

- **URL:** https://code.claude.com/docs/en/scheduled-tasks
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (scheduled tasks, cloud scheduled tasks)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/056-anthropic-tarefas-agendadas.md`](../../fontes/056-anthropic-tarefas-agendadas.md)

## Summary

`/loop` repeats a prompt on an interval within the session (watch a build or PR); recurring tasks expire 30 days after creation. For scheduling that doesn't depend on a session, there are Desktop tasks (local files) and cloud scheduled tasks (formerly "routines"), triggered by schedule, API call or GitHub event, in research preview.

## What was read

- [Scheduled tasks](https://code.claude.com/docs/en/scheduled-tasks): `/loop`, session scope, restore on `--resume`, 30-day expiry (before v2.1.330, 7), how to cancel, cloud × desktop × `/loop` table.
- [Cloud scheduled tasks](https://code.claude.com/docs/en/routines): research preview, triggers, organization toggle on Team/Enterprise.

## Actionable insights

### Insight 1 — /loop and scheduled tasks: session, desktop and cloud

- **Action:** choose between `/loop`, Desktop and cloud with the table
- **When it matters:** watching something during the session or running without your machine on
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Scheduled tasks; Routines
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/schedule-tasks/SKILL.md`](../claude/skills/schedule-tasks/SKILL.md) (user)

## Conflicts

- **/loop × cloud:** `/loop` goes away with the session (and expires); cloud runs without your machine but is a research preview and may change.
- **Stopping a loop:** `Esc` and `Ctrl+C` don't stop a `/loop 5m`; ask Claude to cancel it.

## Open items

Test a short `/loop` and create a test cloud task.
