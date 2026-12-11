# Source 060 — Manage sessions: resume, name, resume by PR, /recap and /btw

- **URL:** https://code.claude.com/docs/en/sessions
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (Sessions, tabela de comandos)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/060-anthropic-sessoes.md`](../../fontes/060-anthropic-sessoes.md)

## Summary

Sessions are saved continuously to local transcripts. `claude --continue` reopens the directory's most recent one; `--resume` opens the picker or resumes by name, ID or path; `--from-pr <number>` filters sessions linked to a PR. `/recap` makes a one-line summary and `/btw` asks a side question that stays out of the conversation.

## What was read

- [Sessions](https://code.claude.com/docs/en/sessions): entry points, permission mode restore, picker, transcripts.
- [Commands](https://code.claude.com/docs/en/commands): `/recap`, `/btw`.

## Actionable insights

### Insight 1 — Manage sessions: resume, name, resume by PR, /recap and /btw

- **Action:** name long sessions and resume by name or PR
- **When it matters:** work that spans days
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Sessions; Commands
- **Checked against official docs:** yes (`/recap` and `/btw` only from the table)

## Artifacts produced

- [`en-us/claude/skills/manage-sessions/SKILL.md`](../claude/skills/manage-sessions/SKILL.md) (user)

## Conflicts

- **Complements 005/009:** the handoff (005) keeps state in a file; resuming the session brings back the whole conversation, with its context cost.
- **/btw × context:** the side question stays out of the conversation, but the only source is the table row.

## Open items

Test `--from-pr` on a real PR.
