# Source 035 — Review SuiteScript conversion PRs with the Claude Code GitHub Action

- **URL:** https://code.claude.com/docs/en/github-actions
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial (Claude Code GitHub Actions) + repositório anthropics/claude-code-action
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/035-claude-code-action-revisao-pr.md`](../../fontes/035-claude-code-action-revisao-pr.md)

## Summary

The official docs show how to install the GitHub Action (`/install-github-app` or manually with `examples/claude.yml`) and an automatic review workflow with the `code-review` plugin. The skill sums it up and ties it to the package: the action reads the repository's CLAUDE.md and rules, so the conversion conventions also apply to PR review.

## What was read

- [GitHub Actions](https://code.claude.com/docs/en/github-actions): `/install-github-app`, secrets, `id-token: write`, workflow with `code-review@claude-plugins-official` and `claude_args`.
- [claude-code-action](https://github.com/anthropics/claude-code-action): `examples/claude.yml`.

## Actionable insights

### Insight 1 — PR review with the same rules

- **Action:** install the action and the review workflow
- **When it matters:** conversion repository with PRs
- **Artifact type:** skill (guide)
- **Install destination:** user (skill); project (workflow)
- **Source section:** Claude Code GitHub Actions
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/review-pr-with-claude-action/SKILL.md`](../claude/skills/review-pr-with-claude-action/SKILL.md) (user)

## Conflicts

- **Automatic review × test:** the action comments on code; it doesn't run the script in the account. A sandbox test is still required.
- **Cost:** each PR uses API credit or quota; in a large repository, narrow the triggers.

## Open items

Install in a test repository and check whether the review flags 2.1 problems with the source 022 CLAUDE.md.
