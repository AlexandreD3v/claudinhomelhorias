---
name: agendar-tarefas
description: >
  Guia para repetir ou agendar prompts: /loop dentro da sessão, tarefas do
  Desktop e tarefas agendadas na nuvem (horário, API, GitHub), com limites e
  como cancelar.
when_to_use: >
  Quando o usuário quer monitorar algo em intervalo, um lembrete na sessão,
  ou uma tarefa recorrente que rode sem a máquina.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "056"
  url: "https://code.claude.com/docs/en/scheduled-tasks"
  acesso: "2026-12-11"
---

# agendar-tarefas

Fontes: [Scheduled tasks](https://code.claude.com/docs/en/scheduled-tasks) e [cloud scheduled tasks](https://code.claude.com/docs/en/routines).

| | Nuvem | Desktop | `/loop` |
| --- | --- | --- | --- |
| Roda sem sua máquina | sim | não | não |
| Arquivos locais | não | sim | sim |
| Dura | até apagar | até apagar | a sessão; recorrente expira em 30 dias |

## /loop

- `/loop 5m <prompt>` repete o prompt; `--resume`/`--continue` restaura tarefas não expiradas.
- Para parar, peça ao Claude ("cancele o loop do build"); `Esc` e `Ctrl+C` não param.
- Tarefa recorrente expira 30 dias após criada (antes da v2.1.330, 7 dias).

## Nuvem (antes "routines")

Configuração salva (prompt, repositórios, conectores) que roda na infraestrutura da Anthropic por horário, chamada de API ou evento do GitHub. **Research preview:** comportamento e limites podem mudar. Em Team/Enterprise, um Owner liga em Organization settings › Capabilities.
