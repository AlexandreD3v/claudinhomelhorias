---
name: revisar-pr-com-claude-action
description: >
  Guia da Claude Code GitHub Action para revisar PRs de conversão
  SuiteScript: instalação, workflow de revisão com o plugin code-review,
  permissões e custo.
when_to_use: >
  Quando o usuário quer revisão automática de PR, @claude no GitHub, ou
  pergunta como ligar o Claude ao GitHub Actions.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "035"
  url: "https://code.claude.com/docs/en/github-actions"
  acesso: "2026-12-11"
---

# revisar-pr-com-claude-action

Guia para revisar PRs de conversão SuiteScript com a [Claude Code GitHub Action](https://github.com/anthropics/claude-code-action), pela [doc oficial](https://code.claude.com/docs/en/github-actions).

## Instalar

- Rápido: no Claude Code, `/install-github-app` (só repositórios github.com). Ele instala o app, grava o segredo (`ANTHROPIC_API_KEY` ou `CLAUDE_CODE_OAUTH_TOKEN`) e cria os workflows.
- Manual: instale o app, crie o segredo e copie [`examples/claude.yml`](https://github.com/anthropics/claude-code-action/blob/main/examples/claude.yml) para `.github/workflows/`. Ele responde a `@claude` em issues e PRs.

## Revisão automática de PR

A doc mostra um workflow com `plugins: "code-review@claude-plugins-official"` e `prompt: "/code-review:code-review --comment …"`, permissões `contents: read`, `pull-requests: read`, `issues: read` e `id-token: write` (exigida pela action). Mantenha a linha `claude_args` com `--allowedTools "mcp__github_inline_comment__create_inline_comment"`, senão os comentários em linha não saem.

## Para conversão SuiteScript

- O Claude da action lê o `CLAUDE.md` do repositório: mantenha nele o trecho `claude-md-conversao-suitescript` (fonte 022) e as regras.
- Peça na revisão: anotação 2.1, `nlapi*` restante, governança (skill da fonte 026), testes Jest (fonte 031).

## Cuidados

- Cada execução consome API ou cota da assinatura.
- Em repositório público, PR de fork não recebe segredos.
- Revisão automática não é teste em sandbox.
