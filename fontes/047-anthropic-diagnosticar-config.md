# Fonte 047 — Diagnosticar configuração que não pegou: /context, /memory, /hooks, /mcp, /doctor

- **URL:** https://code.claude.com/docs/en/debug-your-config
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (Debug your config, Context window)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A doc de diagnóstico separa duas perguntas: o arquivo carregou? Se sim, a instrução está bem escrita? `/context` mostra o que ocupa o contexto e de onde veio; `/memory`, `/hooks`, `/mcp`, `/status` e `/doctor` checam cada camada. Se carregou e ainda é ignorada, o problema costuma ser ambiguidade, conflito ou arquivo longo.

## O que foi lido

- [Debug your config](https://code.claude.com/docs/en/debug-your-config): tabela de comandos, CLAUDE.md de subdiretório carrega sob demanda, aderência cai com instrução vaga, conflito ou arquivo longo.
- [Context window](https://code.claude.com/docs/en/context-window): o que ocupa o contexto.

## Insights acionáveis

### Insight 1 — Diagnosticar configuração que não pegou: /context, /memory, /hooks, /mcp, /doctor

- **Ação:** seguir o roteiro antes de reescrever regras
- **Quando importa:** uma regra, hook, skill ou MCP parece não funcionar
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Debug your config
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/diagnosticar-config/SKILL.md`](../claude/skills/diagnosticar-config/SKILL.md) (usuario)

## Conflitos

- **Sobreposição com a 008:** a 008 usa `/context` para enxugar; aqui o foco é configuração que não pegou.
- **Carregou × obedeceu:** o hook da fonte 038 prova a carga; obediência garantida só com hook de bloqueio (fonte 022).

## Pendências

Rodar o roteiro num caso real de regra ignorada.
