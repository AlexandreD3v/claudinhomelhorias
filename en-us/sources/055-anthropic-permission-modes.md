# Source 055 — Choose the permission mode and configure Auto mode

- **URL:** https://code.claude.com/docs/en/permission-modes
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (permission modes, auto mode config, cobrança do classificador)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/055-anthropic-modos-de-permissao.md`](../../fontes/055-anthropic-modos-de-permissao.md)

## Summary

The modes (`default`/`manual`, `acceptEdits`, `plan`, `auto`, `dontAsk`, `bypassPermissions`) set what runs without asking; deny rules apply in all of them. In Auto mode, a classifier blocks what it judges irreversible or outside your environment; by default it trusts only the directory and the repository remotes, and `autoMode.environment` widens that. Classifier calls count as token usage.

## What was read

- [Permission modes](https://code.claude.com/docs/en/permission-modes): mode table, Shift+Tab, `defaultMode`, `auto`/`bypassPermissions` don't apply in project settings, v2.1.283+ starts in auto.
- [Auto mode config](https://code.claude.com/docs/en/auto-mode-config): `autoMode.environment`, `/auto-mode-setup`, scopes.
- [Classifier billing](https://code.claude.com/docs/en/auto-mode-classifier-billing): requests count as token usage.

## Actionable insights

### Insight 1 — Choose the permission mode and configure Auto mode

- **Action:** choose the mode per task and set the trusted environment
- **When it matters:** sessions with many prompts or work in a sensitive repository
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Permission modes; Auto mode config
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/choose-permission-mode/SKILL.md`](../claude/skills/choose-permission-mode/SKILL.md) (user)

## Conflicts

- **Auto mode × control:** fewer prompts, but a second model decides; for conversion with sandbox credentials, keep the deny rules and hooks (sources 012, 024, 025).
- **New default:** the docs say from v2.1.283 auto is the starting mode for interactive sessions; on earlier versions, only on some plans. Check with `/status`.
- **Overlap with 012:** 012 covers deny and sandbox; this is about choosing the mode.

## Open items

Check which mode this user's sessions start in and whether the classifier is available on the account.
