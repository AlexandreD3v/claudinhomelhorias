---
name: entender-tool-search-mcp
description: >
  Explica o tool search do MCP: só nomes e instruções carregam no início,
  definições sob demanda; quando é desligado e o efeito no contexto.
when_to_use: >
  Quando o usuário pergunta quantos servidores MCP manter, por que um
  servidor lento atrasa, ou sobre ENABLE_TOOL_SEARCH.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "064"
  url: "https://code.claude.com/docs/en/mcp"
  acesso: "2026-12-11"
---

# entender-tool-search-mcp

Fonte: [MCP › Scale with MCP tool search](https://code.claude.com/docs/en/mcp) (**leitura parcial**).

- Com tool search, só nomes de ferramentas e instruções dos servidores carregam no início; as definições vêm quando o Claude precisa. Somar servidores pesa pouco no contexto.
- Está ligado por padrão nos modelos atuais; em modelos mais antigos (e em algumas implantações), tudo carrega de início.
- `ENABLE_TOOL_SEARCH=false` desliga. Sem tool search, o Claude usa outra ferramenta para esperar servidores e **não** é avisado de servidor que falhou.
- Com tool search, um servidor que termina de conectar durante o turno fica disponível no mesmo turno.

Para ver o efeito: `/context` mostra a categoria de ferramentas MCP.
