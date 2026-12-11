# Source 054 — /fewer-permission-prompts and /update-config: fewer permission prompts, with review

- **URL:** https://code.claude.com/docs/en/commands
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (tabela de comandos)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/054-anthropic-menos-prompts-de-permissao.md`](../../fontes/054-anthropic-menos-prompts-de-permissao.md)

## Summary

Two bundled skills: `/fewer-permission-prompts` scans your transcripts for frequently repeated read-only Bash and MCP calls and adds a prioritized allowlist to the project `.claude/settings.json`; `/update-config` edits settings from a plain-text request. The only source is the commands table row.

## What was read

- [Commands](https://code.claude.com/docs/en/commands): rows for `/fewer-permission-prompts` and `/update-config` (for theme and model, `/config`).

## Actionable insights

### Insight 1 — /fewer-permission-prompts and /update-config: fewer permission prompts, with review

- **Action:** run, review each allowlist item and keep the denies
- **When it matters:** many repeated permission prompts for reads
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Commands (table)
- **Checked against official docs:** yes, table row only

## Artifacts produced

- [`en-us/claude/skills/reduce-permission-prompts/SKILL.md`](../claude/skills/reduce-permission-prompts/SKILL.md) (user)

## Conflicts

- **Fewer prompts × more risk:** the allowlist widens what runs without asking. Review item by item and keep the source 012 `deny` rules.
- **No dedicated page:** details are only in the commands table.

## Open items

Run it on a project and review the proposed allowlist.
