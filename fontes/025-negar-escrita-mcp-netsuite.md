# Fonte 025 — Negar no Claude Code as ferramentas de escrita do conector MCP NetSuite

- **URL:** https://code.claude.com/docs/en/permissions
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial de permissões do Claude Code + Seamset (nomes de ferramenta, comunitário)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A fonte 023 deixou em aberto que o conector MCP do NetSuite pode criar e alterar registros. A doc oficial de permissões permite negar uma ferramenta MCP pelo nome completo `mcp__<servidor>__<ferramenta>`. Os nomes `ns_createRecord` e `ns_updateRecord` vêm só de um guia comunitário, então o fragmento sai **inativo**, com um nome de servidor de mentira que não casa com nada: **confirmar com /mcp antes de ativar**.

## O que foi lido

- [Permissões](https://code.claude.com/docs/en/permissions): `mcp__<servidor>__<ferramenta>`, `mcp__<servidor>__*`; globs no nome da ferramenta valem em deny; regra `mcp__` com parênteses é ignorada.
- [Seamset](https://seamset.com/guides/ai-suitescript-development) (comunitário): cita `ns_createRecord`, `ns_updateRecord`, `ns_getRecordTypeMetadata`, `ns_getSuiteQLMetadata`.

## Insights acionáveis

### Insight 1 — negar escrita, manter leitura

- **Ação:** em `/mcp`, ver os nomes reais das ferramentas de escrita; trocar o servidor e os nomes no fragmento; só então mesclar no `.claude/settings.json`
- **Quando importa:** quando o conector NetSuite (fonte 023) está ligado no Claude Code
- **Tipo de artefato:** fragmento de settings (inativo)
- **Destino de instalação:** projeto
- **Seção de origem:** Permissions › MCP
- **Conferido na doc oficial:** sim para a sintaxe; **não** para os nomes `ns_*`, que vêm de fonte comunitária

## Artefatos gerados

- [`claude/settings/negar-escrita-mcp-netsuite.exemplo.json`](../claude/settings/negar-escrita-mcp-netsuite.exemplo.json) (projeto; inativo até editar)

## Conflitos

- **Nomes das ferramentas:** a Seamset cita `ns_createRecord`/`ns_updateRecord`; a página Standard Tools da Oracle que consegui ler não lista nomes. Até conferir em `/mcp`, trate os nomes como hipótese.
- **Negar o servidor inteiro × negar só escrita:** `mcp__<servidor>__*` é seguro e oficial, mas tira também as consultas. Negar só a escrita mantém a leitura, desde que os nomes estejam certos.

## Pendências

Conferir os nomes reais em `/mcp` numa conta com o conector e, se houver outras ferramentas de escrita (transformar registro etc.), acrescentá-las.
