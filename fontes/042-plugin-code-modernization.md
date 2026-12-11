# Fonte 042 — Plugin oficial code-modernization aplicado à conversão SuiteScript

- **URL:** https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-modernization
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Anthropic (claude-plugins-official, plugin code-modernization)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O plugin oficial `code-modernization` organiza uma modernização em etapas, com um brief que você aprova, uma etapa de verificação que busca provar equivalência e a regra de que nada edita o código legado. A skill explica como usá-lo na conversão 1.0 → 2.1, junto da skill da Oracle (fonte 020) e dos testes Jest (fonte 031).

## O que foi lido

- [README do plugin](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-modernization): instalação, `/code-modernization:modernize`, etapas, `analysis/<nome>/`, aviso de muitos agentes.

## Insights acionáveis

### Insight 1 — converter com aprovação e prova

- **Ação:** instalar o plugin e pilotar num módulo
- **Quando importa:** conversões grandes
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** README do plugin
- **Conferido na doc oficial:** sim (repositório oficial da Anthropic)

## Artefatos gerados

- [`claude/skills/modernizar-com-prova/SKILL.md`](../claude/skills/modernizar-com-prova/SKILL.md) (usuario)

## Conflitos

- **Genérico × específico:** o plugin serve a qualquer linguagem; o mapa de APIs 1.0 → 2.1 vem da skill da Oracle (fonte 020).
- **"Prova" × teste:** o `verify` só prova algo com teste executável ou sandbox.

## Pendências

Pilotar num módulo real e medir custo e qualidade.
