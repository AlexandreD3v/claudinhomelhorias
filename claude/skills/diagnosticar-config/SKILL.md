---
name: diagnosticar-config
description: >
  Roteiro oficial para descobrir por que uma instrução, regra, hook, skill
  ou MCP não teve efeito: primeiro se carregou, depois se está bem escrita.
when_to_use: >
  Quando o usuário diz que o Claude ignorou uma instrução, ou que um hook,
  skill, regra ou servidor MCP não funciona.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "047"
  url: "https://code.claude.com/docs/en/debug-your-config"
  acesso: "2026-12-11"
---

# diagnosticar-config

Fontes: [Debug your config](https://code.claude.com/docs/en/debug-your-config) e [Context window](https://code.claude.com/docs/en/context-window).

## 1. Carregou?

| Comando | Mostra |
| --- | --- |
| `/context` (`/context all` em tela cheia) | o que ocupa o contexto, por categoria e origem |
| `/memory` | arquivos de memória por escopo; pasta e chave da auto memory |
| `/hooks` | hooks ativos |
| `/mcp` | servidores MCP e status |
| `/status` | fontes de settings ativas, inclusive gerenciadas |
| `/doctor` | settings inválidos, extensões sem uso, subagentes com nome duplicado, CLAUDE.md derivável do código |
| `/debug [problema]` | liga log de depuração e pede diagnóstico |

CLAUDE.md de subdiretório carrega sob demanda, não no início. Regra com `paths` só entra quando um arquivo que combina é lido.

## 2. Carregou e é ignorada?

A aderência cai quando a instrução é vaga, quando dois arquivos se contradizem, ou quando o arquivo ficou longo. Reescreva curto e específico, remova o conflito, ou transforme em hook se precisa de garantia.

Devolva: camada verificada, resultado, causa provável e correção.
