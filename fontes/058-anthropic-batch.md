# Fonte 058 — /batch: mudança em larga escala em paralelo, uma worktree por unidade

- **URL:** https://code.claude.com/docs/en/commands
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (tabela de comandos, worktrees)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A skill embutida `/batch <instrução>` pesquisa a base, divide o trabalho em 5 a 30 unidades independentes e mostra o plano; aprovado, lança um subagente em segundo plano por unidade, cada um numa worktree isolada, que implementa, roda testes e abre PR ou relata. Exige repositório git (ou hook `WorktreeCreate`).

## O que foi lido

- [Commands](https://code.claude.com/docs/en/commands): linha do `/batch`.
- [Worktrees](https://code.claude.com/docs/en/worktrees): isolamento por worktree.

## Insights acionáveis

### Insight 1 — /batch: mudança em larga escala em paralelo, uma worktree por unidade

- **Ação:** usar quando as unidades são de fato independentes
- **Quando importa:** converter muitos scripts que não dependem uns dos outros
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Commands (tabela); Worktrees
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/usar-batch/SKILL.md`](../claude/skills/usar-batch/SKILL.md) (usuario)

## Conflitos

- **Sobreposição com 010/018:** worktree (010) e delegar-e-revisar (018) continuam valendo; `/batch` automatiza a divisão.
- **Paralelo × cota:** cada unidade é um agente; 30 unidades gastam em paralelo.
- **Independência:** scripts que compartilham biblioteca não são unidades independentes.

## Pendências

Rodar `/batch` em 5 scripts independentes num repositório de teste.
