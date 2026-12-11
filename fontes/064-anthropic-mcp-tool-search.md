# Fonte 064 — Tool search do MCP: definições de ferramentas carregadas sob demanda

- **URL:** https://code.claude.com/docs/en/mcp
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (MCP › Scale with MCP tool search)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Com tool search (padrão nos modelos atuais), só os nomes das ferramentas e as instruções dos servidores MCP entram no início da sessão; as definições carregam quando o Claude precisa. Isso reduz o custo de ter vários servidores. Sem tool search (`ENABLE_TOOL_SEARCH=false` ou modelos antigos), tudo carrega de início e falhas de conexão não são relatadas ao Claude. Li só as partes sobre tool search. **Leitura parcial** da fonte.

## O que foi lido

- [MCP › Scale with MCP tool search](https://code.claude.com/docs/en/mcp): adiamento das definições, modelos com suporte, `ENABLE_TOOL_SEARCH`, comportamento com servidor lento ou que falhou.

## Insights acionáveis

### Insight 1 — Tool search do MCP: definições de ferramentas carregadas sob demanda

- **Ação:** considerar o efeito no contexto antes de somar servidores MCP
- **Quando importa:** muitos servidores MCP ou servidor lento
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** MCP › Scale with MCP tool search
- **Conferido na doc oficial:** parcial: só as menções a tool search

## Artefatos gerados

- [`claude/skills/entender-tool-search-mcp/SKILL.md`](../claude/skills/entender-tool-search-mcp/SKILL.md) (usuario)

## Conflitos

- **Complementa a 006:** skills pelo MCP (006) e tool search tratam de contexto; aqui é a carga das ferramentas.
- **Leitura parcial:** não li a seção inteira nem as variáveis de limite de saída e tempo.

## Pendências

Ler a seção inteira e as variáveis de saída/tempo do MCP.
