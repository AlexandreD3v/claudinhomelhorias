# Fonte 056 — /loop e tarefas agendadas: sessão, desktop e nuvem

- **URL:** https://code.claude.com/docs/en/scheduled-tasks
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (scheduled tasks, cloud scheduled tasks)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O `/loop` repete um prompt em intervalo dentro da sessão (monitorar build ou PR); tarefas recorrentes expiram 30 dias depois de criadas. Para agenda que não depende de sessão, há tarefas no Desktop (arquivos locais) e tarefas agendadas na nuvem (antes "routines"), por horário, chamada de API ou evento do GitHub, em research preview.

## O que foi lido

- [Scheduled tasks](https://code.claude.com/docs/en/scheduled-tasks): `/loop`, escopo de sessão, restauração no `--resume`, expiração em 30 dias (antes de v2.1.330, 7), como cancelar, tabela nuvem × desktop × `/loop`.
- [Cloud scheduled tasks](https://code.claude.com/docs/en/routines): research preview, gatilhos, toggle de organização em Team/Enterprise.

## Insights acionáveis

### Insight 1 — /loop e tarefas agendadas: sessão, desktop e nuvem

- **Ação:** escolher entre `/loop`, Desktop e nuvem pela tabela
- **Quando importa:** monitorar algo durante a sessão ou rodar sem a máquina ligada
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Scheduled tasks; Routines
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/agendar-tarefas/SKILL.md`](../claude/skills/agendar-tarefas/SKILL.md) (usuario)

## Conflitos

- **/loop × nuvem:** `/loop` some com a sessão (e expira); a nuvem roda sem sua máquina, mas está em research preview e pode mudar.
- **Parar um loop:** `Esc` e `Ctrl+C` não param um `/loop 5m`; peça ao Claude para cancelar.

## Pendências

Testar um `/loop` curto e criar uma tarefa na nuvem de teste.
