# Fonte 054 — /fewer-permission-prompts e /update-config: menos pedidos de permissão, com revisão

- **URL:** https://code.claude.com/docs/en/commands
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (tabela de comandos)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Duas skills embutidas: `/fewer-permission-prompts` varre seus transcritos atrás de chamadas Bash e MCP só de leitura muito repetidas e acrescenta uma allowlist priorizada ao `.claude/settings.json` do projeto; `/update-config` edita o settings a partir de um pedido em texto. A fonte é só a linha da tabela de comandos.

## O que foi lido

- [Commands](https://code.claude.com/docs/en/commands): linhas de `/fewer-permission-prompts` e `/update-config` (para tema e modelo, `/config`).

## Insights acionáveis

### Insight 1 — /fewer-permission-prompts e /update-config: menos pedidos de permissão, com revisão

- **Ação:** rodar, revisar cada item da allowlist e manter os deny
- **Quando importa:** muitos pedidos repetidos de permissão para leitura
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Commands (tabela)
- **Conferido na doc oficial:** sim, só a linha da tabela

## Artefatos gerados

- [`claude/skills/reduzir-prompts-permissao/SKILL.md`](../claude/skills/reduzir-prompts-permissao/SKILL.md) (usuario)

## Conflitos

- **Menos prompts × mais risco:** a allowlist amplia o que roda sem perguntar. Revise item por item e mantenha os `deny` da fonte 012.
- **Sem página própria:** o detalhe está só na tabela de comandos.

## Pendências

Rodar num projeto e revisar a allowlist proposta.
