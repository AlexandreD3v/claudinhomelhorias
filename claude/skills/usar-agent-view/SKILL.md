---
name: usar-agent-view
description: >
  Guia do agent view: claude agents, mandar a sessão ao fundo com /bg ou
  seta para a esquerda, copiar com /fork, anexar e soltar. Research preview.
when_to_use: >
  Quando o usuário roda várias tarefas longas e quer acompanhá-las num só
  lugar, ou pergunta por claude agents, /bg ou /fork.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "059"
  url: "https://code.claude.com/docs/en/agent-view"
  acesso: "2026-12-11"
---

# usar-agent-view

Fonte: [Agent view](https://code.claude.com/docs/en/agent-view) (**leitura parcial**; research preview).

- `claude agents` abre o painel: sessões rodando, esperando você, concluídas. `Esc` volta ao shell.
- `Enter` ou `→` numa linha anexa a sessão; `←` num prompt vazio solta e volta ao painel.
- Na sessão aberta: `/bg` (ou `/background`) manda para o fundo; `←` num prompt vazio faz o mesmo e abre o painel.
- `/fork` copia a conversa para uma nova sessão em segundo plano; com o agent view desligado, vira um subagente bifurcado.

Cuidados: sessões em paralelo multiplicam o uso. Requisito de versão e plano não foi lido: confira na página antes de depender disso.
