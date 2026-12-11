---
name: gerenciar-sessoes
description: >
  Guia de sessões: --continue, --resume por nome, ID ou caminho, --from-pr,
  /recap e /btw para perguntar sem poluir a conversa.
when_to_use: >
  Quando o usuário quer retomar uma conversa, achar a sessão de um PR,
  resumir a sessão ou fazer uma pergunta lateral.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "060"
  url: "https://code.claude.com/docs/en/sessions"
  acesso: "2026-12-11"
---

# gerenciar-sessoes

Fontes: [Sessions](https://code.claude.com/docs/en/sessions) e [tabela de comandos](https://code.claude.com/docs/en/commands).

| Comando | Faz |
| --- | --- |
| `claude --continue` | reabre a sessão mais recente do diretório |
| `claude --resume` | abre o seletor de sessões |
| `claude --resume <nome\|id\|caminho .jsonl>` | retoma direto |
| `claude --from-pr <número>` | seletor filtrado pelas sessões ligadas ao PR |
| `/recap` | resumo de uma linha da sessão |
| `/btw <pergunta>` | pergunta lateral que não entra na conversa |

Ao retomar pelo terminal sem `-p`, o modo de permissão da sessão volta (com exceções descritas na página). Para estado compacto entre dias, combine com o `HANDOFF.md` (fontes 005 e 036).
