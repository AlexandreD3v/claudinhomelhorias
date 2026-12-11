# Fonte 062 — /autocompact: escolher quando a compactação automática acontece

- **URL:** https://code.claude.com/docs/en/model-config
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (model config, commands, sub-agents)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A janela de auto-compactação define quão cheio o contexto fica antes de o Claude Code compactar. `/autocompact 500k` grava para o modelo atual nas configurações do usuário; `autoCompactWindow` vale para todos os modelos; `--autocompact` vale por execução; `CLAUDE_CODE_AUTO_COMPACT_WINDOW` vence os demais. Subagentes têm `autoCompactWindow` próprio (v2.1.296+). Mínimo de 100K; teto na janela do modelo.

## O que foi lido

- [Model config › Set the auto-compact window](https://code.claude.com/docs/en/model-config): onde definir, formatos (`200000`, `500k`, `1M`, `200`), precedência, teto.
- [Commands](https://code.claude.com/docs/en/commands): `/autocompact [auto|<tokens>]`.
- [Sub-agents](https://code.claude.com/docs/en/sub-agents): `autoCompactWindow` (v2.1.296+).

## Insights acionáveis

### Insight 1 — /autocompact: escolher quando a compactação automática acontece

- **Ação:** testar uma janela e comparar qualidade e custo
- **Quando importa:** sessões longas que compactam cedo demais ou tarde demais
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Model config › Set the auto-compact window
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/ajustar-autocompact/SKILL.md`](../claude/skills/ajustar-autocompact/SKILL.md) (usuario)

## Conflitos

- **Compactar tarde × custo e atenção:** janela maior guarda mais detalhe, mas cada turno custa mais e regras longas recebem menos atenção.
- **Relação com 004/007/036:** enxugar (004), instruções de compactação (007) e hooks de memória (036) continuam valendo com qualquer janela.

## Pendências

Medir uma sessão com `auto` e outra com janela menor e comparar.
