# Fonte 035 — Revisar PRs de conversão SuiteScript com a Claude Code GitHub Action

- **URL:** https://code.claude.com/docs/en/github-actions
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial (Claude Code GitHub Actions) + repositório anthropics/claude-code-action
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A doc oficial mostra como instalar a GitHub Action (`/install-github-app` ou manual com `examples/claude.yml`) e um workflow de revisão automática com o plugin `code-review`. A skill resume isso e liga ao pacote: a action lê o CLAUDE.md e as regras do repositório, então as convenções de conversão valem também na revisão do PR.

## O que foi lido

- [GitHub Actions](https://code.claude.com/docs/en/github-actions): `/install-github-app`, segredos, `id-token: write`, workflow com `code-review@claude-plugins-official` e `claude_args`.
- [claude-code-action](https://github.com/anthropics/claude-code-action): `examples/claude.yml`.

## Insights acionáveis

### Insight 1 — revisão no PR com as mesmas regras

- **Ação:** instalar a action e o workflow de revisão
- **Quando importa:** repositório de conversão com PRs
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario (skill); projeto (workflow)
- **Seção de origem:** Claude Code GitHub Actions
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/revisar-pr-com-claude-action/SKILL.md`](../claude/skills/revisar-pr-com-claude-action/SKILL.md) (usuario)

## Conflitos

- **Revisão automática × teste:** a action comenta o código; não roda o script na conta. Teste no sandbox continua obrigatório.
- **Custo:** cada PR consome API ou cota; em repositório grande, restrinja os gatilhos.

## Pendências

Instalar num repositório de teste e conferir se a revisão aponta problemas de 2.1 com o CLAUDE.md da fonte 022.
