# Fonte 051 — Plugin hookify: transformar um comportamento indesejado em hook com uma frase

- **URL:** https://github.com/anthropics/claude-plugins-official/tree/main/plugins/hookify
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Anthropic (claude-plugins-official, plugin hookify)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O `hookify` cria regras em Markdown (`.claude/hookify.<nome>.local.md`) com `event`, `pattern` (regex) e `action` (`warn` ou `block`), a partir de `/hookify <comportamento>` ou analisando a conversa. Cumpre a ideia da fonte 022: se você repete a instrução, vire hook.

## O que foi lido

- [README do hookify](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/hookify): `/hookify`, `/hookify:list`, `/hookify:configure`, `/hookify:help`; eventos `bash`, `file`, `stop`, `prompt`, `all`; ações `warn` (padrão) e `block`.

## Insights acionáveis

### Insight 1 — Plugin hookify: transformar um comportamento indesejado em hook com uma frase

- **Ação:** usar `/hookify` quando a mesma correção se repete
- **Quando importa:** erro repetido que um regex pega
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** README › Rule Configuration Format
- **Conferido na doc oficial:** sim (repositório oficial)

## Artefatos gerados

- [`claude/skills/usar-hookify/SKILL.md`](../claude/skills/usar-hookify/SKILL.md) (usuario)

## Conflitos

- **hookify × script com jq:** regra regex é rápida de criar, mas não substitui um script que entende o JSON (como os das fontes 011, 022, 024).
- **Arquivos locais:** o plugin grava `.local.md` no projeto; revise o que ele cria.

## Pendências

Criar uma regra para `nlapi` e comparar com o hook da 022.
