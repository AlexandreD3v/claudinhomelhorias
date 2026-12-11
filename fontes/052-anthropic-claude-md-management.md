# Fonte 052 — Plugin claude-md-management: auditar o CLAUDE.md e capturar lições da sessão

- **URL:** https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-md-management
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Anthropic (claude-plugins-official, plugin claude-md-management)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O plugin traz a skill `claude-md-improver`, que audita os CLAUDE.md contra o código atual, e o comando `/revise-claude-md`, que captura no fim da sessão o que faltou. É manutenção da memória persistente; o risco é inchar o CLAUDE.md.

## O que foi lido

- [README](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-md-management): tabela das duas ferramentas, exemplos de uso.

## Insights acionáveis

### Insight 1 — Plugin claude-md-management: auditar o CLAUDE.md e capturar lições da sessão

- **Ação:** auditar periodicamente e revisar o diff antes de aceitar
- **Quando importa:** CLAUDE.md desatualizado ou lição nova no fim da sessão
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** README
- **Conferido na doc oficial:** sim (repositório oficial)

## Artefatos gerados

- [`claude/skills/manter-claude-md/SKILL.md`](../claude/skills/manter-claude-md/SKILL.md) (usuario)

## Conflitos

- **Capturar × enxugar:** `/revise-claude-md` grava no CLAUDE.md; a doc de memória pede menos de ~200 linhas. Revise o diff e mova o que for regra para `rules/` ou hook.
- **Sobreposição com a 037:** o arquivo de lições separado é outra forma de capturar sem inchar o CLAUDE.md.

## Pendências

Rodar a auditoria neste repositório e medir quantas linhas sugere.
