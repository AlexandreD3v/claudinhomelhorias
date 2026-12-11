---
name: manter-claude-md
description: >
  Guia do plugin oficial claude-md-management: auditar CLAUDE.md contra o
  código (claude-md-improver) e capturar lições da sessão
  (/revise-claude-md) sem inchar o arquivo.
when_to_use: >
  Quando o CLAUDE.md parece desatualizado, a sessão revelou contexto que
  faltava, ou o usuário pergunta pelo plugin.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "052"
  url: "https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-md-management"
  acesso: "2026-12-11"
---

# manter-claude-md

Fonte: [claude-md-management](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-md-management).

`/plugin install claude-md-management@claude-plugins-official`.

| | `claude-md-improver` (skill) | `/revise-claude-md` (comando) |
| --- | --- | --- |
| Para | alinhar CLAUDE.md com o código | capturar lições da sessão |
| Quando | manutenção periódica | fim de sessão que revelou contexto |
| Como | "audite meus CLAUDE.md" | `/revise-claude-md` |

## Cuidados

- Revise o diff antes de aceitar. Meta: CLAUDE.md abaixo de ~200 linhas.
- Lição que virou regra fixa vai para `.claude/rules/` ou hook (fontes 022 e 037).
