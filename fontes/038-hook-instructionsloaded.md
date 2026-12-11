# Fonte 038 — Registrar o que entrou no contexto com o hook InstructionsLoaded

- **URL:** https://code.claude.com/docs/en/hooks
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial de hooks e de diagnóstico de configuração do Claude Code
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Antes de culpar o modelo por ignorar uma regra, vale provar que ela carregou. O evento `InstructionsLoaded` dispara quando um CLAUDE.md ou `.claude/rules/*.md` entra no contexto, com o motivo (`session_start`, `path_glob_match`, `compact`…). O hook só anota num log; a doc diz que o evento não tem controle de decisão.

## O que foi lido

- [Hooks](https://code.claude.com/docs/en/hooks): `InstructionsLoaded`, campos `file_path`, `memory_type`, `load_reason`, `globs`, `trigger_file_path`, `parent_file_path`; exit code ignorado.
- [Diagnóstico](https://code.claude.com/docs/en/debug-your-config): `/memory` e `/context` para ver o que carregou.

## Insights acionáveis

### Insight 1 — provar que a regra carregou

- **Ação:** instalar o hook e ler `.claude/instrucoes-carregadas.log`
- **Quando importa:** quando uma regra com `paths` parece ignorada
- **Tipo de artefato:** hook + bloco de settings
- **Destino de instalação:** projeto
- **Seção de origem:** Hooks › InstructionsLoaded
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/hooks/registrar-instrucoes-carregadas.sh`](../claude/hooks/registrar-instrucoes-carregadas.sh) + [`bloco-registrar-instrucoes-carregadas.json`](../claude/hooks/bloco-registrar-instrucoes-carregadas.json) (projeto; testado com JSON simulado)

## Conflitos

- **Carregou × obedeceu:** o log prova a carga, não a obediência. Para garantir, use hook de bloqueio (fonte 022).

## Pendências

Testar numa sessão: abrir um arquivo de `FileCabinet/SuiteScripts/` e ver a linha `path_glob_match` da regra da 022.
