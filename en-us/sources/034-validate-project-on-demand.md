# Source 034 — Validate the SuiteCloud project on demand only (skill with disable-model-invocation)

- **URL:** https://code.claude.com/docs/en/skills
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial de skills do Claude Code + release notes do SuiteCloud CLI 4.0.0
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/034-validar-projeto-sob-demanda.md`](../../fontes/034-validar-projeto-sob-demanda.md)

## Summary

Since CLI 4.0 validates on the server, a hook running `project:validate` on every edit would hit the account constantly. The skills docs allow `disable-model-invocation: true`: the skill runs only when you type the command. It becomes a short skill that validates, summarizes the JSON and stops at any login prompt.

## What was read

- [Skills](https://code.claude.com/docs/en/skills): `disable-model-invocation: true` stops Claude from calling the skill on its own.
- [Release notes](https://github.com/oracle/netsuite-suitecloud-sdk/releases): 4.0.0 removes local validation; `--json`.

## Actionable insights

### Insight 1 — validate when the person asks

- **Action:** install the skill and call `/validate-suitecloud-project` before the PR
- **When it matters:** SDF project with a sandbox auth ID
- **Artifact type:** on-demand skill
- **Install destination:** user
- **Source section:** Skills › frontmatter
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/validate-suitecloud-project/SKILL.md`](../claude/skills/validate-suitecloud-project/SKILL.md) (user; on demand)

## Conflicts

- **Automatic hook × on demand:** a hook would guarantee it (source 022), but in CLI 4.0 every validation uses the account. On demand wins here; the automatic guarantee lives in CI (source 033).
- **Real credential:** if Claude can run validate, it uses a real sandbox credential; so the skill confirms the auth ID first.

## Open items

Check in your CLI version whether `--server` still exists or became the default; test in a session.
