---
name: usar-hookify
description: >
  Guia do plugin oficial hookify: criar regras em Markdown com regex que
  avisam ou bloqueiam comandos, edições, prompts ou a parada.
when_to_use: >
  Quando o usuário repete a mesma correção, quer transformar uma instrução
  em hook sem escrever script, ou pergunta pelo hookify.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "051"
  url: "https://github.com/anthropics/claude-plugins-official/tree/main/plugins/hookify"
  acesso: "2026-12-11"
---

# usar-hookify

Fonte: [hookify](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/hookify).

## Instalar e usar

`/plugin install hookify@claude-plugins-official`, depois:

- `/hookify <comportamento a evitar>` cria `.claude/hookify.<nome>.local.md`;
- `/hookify` sem argumento analisa a conversa e propõe regras;
- `/hookify:list`, `/hookify:configure` (liga e desliga), `/hookify:help`.

## Formato da regra

```markdown
---
name: bloquear-rm-rf
enabled: true
event: bash
pattern: rm\s+-rf
action: block
---
Comando perigoso. Confira o caminho.
```

Eventos: `bash`, `file` (Edit, Write, MultiEdit), `stop`, `prompt`, `all`. Ação: `warn` (padrão) ou `block`.

## Quando preferir script

Regra que depende do conteúdo do arquivo (ex.: `@NApiVersion 2.1` + `nlapi`) fica melhor num script com `jq` (fonte 022).
