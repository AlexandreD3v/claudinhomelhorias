# Source 050 — Official security-guidance plugin: Claude reviews its own changes for vulnerabilities

- **URL:** https://code.claude.com/docs/en/security-guidance
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code + plugin security-guidance (claude-plugins-official)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/050-anthropic-security-guidance.md`](../../fontes/050-anthropic-security-guidance.md)

## Summary

The `security-guidance` plugin checks dangerous patterns on every edit, runs a model review at the end of each turn and reviews commits. On first run it creates a virtual environment in `~/.claude/security/` and installs the Agent SDK with pip (needs network and a recent Python). The end-of-turn review uses tokens.

## What was read

- [Security guidance](https://code.claude.com/docs/en/security-guidance): requirements (Python 3.7+, 3.10+ for commit review), git repository, venv in `~/.claude/security/`, install, per-edit and per-turn checks.
- [Plugin folder](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/security-guidance).

## Actionable insights

### Insight 1 — Official security-guidance plugin: Claude reviews its own changes for vulnerabilities

- **Action:** install the plugin and follow the warnings
- **When it matters:** code that handles external input, HTML, secrets or network
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Security guidance
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/use-security-guidance/SKILL.md`](../claude/skills/use-security-guidance/SKILL.md) (user)

## Conflicts

- **Security × cost:** the end-of-turn review runs a model in the background and uses tokens.
- **Local install:** the plugin pip-installs Python packages on first run; on a locked-down machine it may fail or need approval.

## Open items

Install on a test machine and check the per-turn cost.
