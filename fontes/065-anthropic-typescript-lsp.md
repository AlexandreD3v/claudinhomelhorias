# Fonte 065 — Plugin typescript-lsp: diagnósticos e ir-para-definição em .ts e .js

- **URL:** https://github.com/anthropics/claude-plugins-official/tree/main/plugins/typescript-lsp
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Anthropic (claude-plugins-official, typescript-lsp) + documentação oficial (code intelligence)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O plugin `typescript-lsp` liga o servidor de linguagem TypeScript ao Claude Code: diagnósticos ao vivo, ir para a definição e achar referências em `.ts`, `.tsx`, `.js`, `.jsx`, `.mts`, `.cts`, `.mjs`, `.cjs`. O Claude pega erros de tipo das próprias edições e lê menos arquivo inteiro. Serve aos `.js` de SuiteScript e aos tipos da fonte 032.

## O que foi lido

- [README](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/typescript-lsp): extensões, `npm install -g typescript-language-server typescript`.
- [Code intelligence](https://code.claude.com/docs/en/plugins/code-intelligence): `/plugin install typescript-lsp@claude-plugins-official`, servidor inicia na primeira edição, não roda em sessões na nuvem.

## Insights acionáveis

### Insight 1 — Plugin typescript-lsp: diagnósticos e ir-para-definição em .ts e .js

- **Ação:** instalar o servidor e o plugin
- **Quando importa:** projeto JavaScript ou TypeScript, inclusive SuiteScript
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Code intelligence; README
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/usar-typescript-lsp/SKILL.md`](../claude/skills/usar-typescript-lsp/SKILL.md) (usuario)

## Conflitos

- **Instalação global:** exige `typescript-language-server` e `typescript` globais via npm.
- **Nuvem:** em sessões na nuvem o servidor de linguagem não inicia.

## Pendências

Instalar e conferir um diagnóstico num `.js` de SuiteScript com os tipos da fonte 032.
