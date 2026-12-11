---
name: reduzir-prompts-permissao
description: >
  Guia de /fewer-permission-prompts (allowlist de leituras repetidas) e
  /update-config (editar settings por pedido), com revisão item a item.
when_to_use: >
  Quando o usuário reclama de pedidos de permissão repetidos ou quer mudar
  settings sem editar JSON à mão.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "054"
  url: "https://code.claude.com/docs/en/commands"
  acesso: "2026-12-11"
---

# reduzir-prompts-permissao

Fonte: [tabela de comandos](https://code.claude.com/docs/en/commands).

## /fewer-permission-prompts

Skill embutida: varre seus transcritos atrás de chamadas Bash e MCP **só de leitura** comuns e acrescenta uma allowlist priorizada ao `.claude/settings.json` do projeto.

## /update-config [pedido]

Skill embutida: descreva a mudança (liberar um comando, variável de ambiente, hook) e o Claude edita o `settings.json` certo. Para tema e modelo, use `/config`.

## Revisão obrigatória

1. Leia o diff do settings antes de aceitar.
2. Remova da allowlist qualquer coisa que escreva, apague ou acesse rede.
3. Mantenha os `deny` existentes (fonte 012); deny vence allow.
