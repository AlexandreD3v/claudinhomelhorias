# Fonte 061 — Medir o custo de contexto das skills e o uso: /skill-doctor, /insights, /stats

- **URL:** https://code.claude.com/docs/en/commands
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (tabela de comandos) + marketplace oficial (session-report, só descrição)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

`/skill-doctor` mostra quanto cada skill custa em contexto e com que frequência é usada (v2.1.252+ e busca de feature flags). `/insights` gera um relatório HTML das sessões recentes; `/stats` abre a aba Stats do `/usage`. O plugin `session-report` aparece no marketplace oficial, mas o README deu 404: só a descrição foi lida. **Leitura parcial** da fonte.

## O que foi lido

- [Commands](https://code.claude.com/docs/en/commands): linhas de `/skill-doctor`, `/insights`, `/stats`.
- Descrição do `session-report` no `marketplace.json` de `anthropics/claude-plugins-official` (README 404).

## Insights acionáveis

### Insight 1 — Medir o custo de contexto das skills e o uso: /skill-doctor, /insights, /stats

- **Ação:** medir antes de instalar mais skills e desligar as que não se pagam
- **Quando importa:** o pacote de skills cresceu (este repositório já tem dezenas)
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Commands (tabela)
- **Conferido na doc oficial:** parcial: só a tabela; README do session-report não lido

## Artefatos gerados

- [`claude/skills/medir-custo-de-skills/SKILL.md`](../claude/skills/medir-custo-de-skills/SKILL.md) (usuario)

## Conflitos

- **Pacote grande × contexto:** este repositório soma muitas skills automáticas; cada descrição ocupa contexto. Medir decide o que manter.
- **session-report:** sem README, não dá para dizer o que ele grava nem como instalar além do marketplace.

## Pendências

Rodar `/skill-doctor` com o pacote instalado e ler o README do `session-report` quando voltar.
