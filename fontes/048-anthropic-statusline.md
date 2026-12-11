# Fonte 048 — Status line com modelo, % de contexto, custo estimado e branch

- **URL:** https://code.claude.com/docs/en/statusline
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (Status line)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A status line roda um comando que recebe o JSON da sessão no stdin e imprime uma linha. Com `context_window.used_percentage` e `cost.total_cost_usd`, dá para ver contexto e custo sem digitar `/context`. A doc avisa que o custo é estimado a preço de tabela.

## O que foi lido

- [Status line](https://code.claude.com/docs/en/statusline): chave `statusLine` (`type: command`), campos do JSON, `refreshInterval`, `/statusline`, custo estimado.

## Insights acionáveis

### Insight 1 — ver contexto e custo o tempo todo

- **Ação:** instalar o script e mesclar `statusLine`
- **Quando importa:** sessões longas (fontes 004 e 008)
- **Tipo de artefato:** script de status line + bloco de settings
- **Destino de instalação:** usuario
- **Seção de origem:** Status line
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/statusline/linha-status.sh`](../claude/statusline/linha-status.sh) (usuario; testado com JSON simulado)

## Conflitos

- **Custo estimado × fatura:** o valor é estimado a preço de tabela e pode diferir do cobrado (doc oficial).

## Pendências

Usar numa sessão real e conferir os valores contra `/context` e `/usage`.
