# Fonte 053 — /code-review local com REVIEW.md e /eval-builder para afinar a revisão

- **URL:** https://code.claude.com/docs/en/code-review-local
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (code-review local, eval-builder)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O `/code-review` (alias `/review`) revisa as mudanças da branch atrás de bugs de correção e pode aplicar correções. Ele segue o `REVIEW.md` da raiz da branch padrão do `origin` (v2.1.333+). O `/eval-builder` roda o review em PRs antigos para ver quais bugs passados ele pegaria e ajuda a afinar o `REVIEW.md`.

## O que foi lido

- [Code review local](https://code.claude.com/docs/en/code-review-local): uso, alvos, `REVIEW.md` da raiz e de subpastas, v2.1.333+, `origin` após fetch.
- [Eval builder](https://code.claude.com/docs/en/eval-builder): eval sobre PRs antigos, afinar `REVIEW.md`.

## Insights acionáveis

### Insight 1 — /code-review local com REVIEW.md e /eval-builder para afinar a revisão

- **Ação:** criar um `REVIEW.md` curto e medir com `/eval-builder`
- **Quando importa:** antes de abrir PR de conversão
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Code review local › REVIEW.md
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/revisar-com-code-review/SKILL.md`](../claude/skills/revisar-com-code-review/SKILL.md) (usuario)
- [`claude/skills/revisar-com-code-review/modelo-review.md`](../claude/skills/revisar-com-code-review/modelo-review.md) (projeto)

## Conflitos

- **Branch atual × branch padrão:** o `REVIEW.md` lido é o da branch padrão do `origin` no último fetch, não o da sua branch. Mudou o arquivo? Faça merge e `git fetch`.
- **Complementa 017/018:** revisão por modelo continua sem substituir teste.

## Pendências

Rodar `/eval-builder` neste tipo de repositório e ver quantos bugs antigos o review pega.
