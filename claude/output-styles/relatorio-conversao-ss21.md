---
name: relatorio-conversao-ss21
description: Respostas em pt-BR que, ao converter SuiteScript, fecham com um relatório fixo (APIs trocadas, sem mapeamento, riscos, teste em sandbox), mantendo o fluxo normal de engenharia.
keep-coding-instructions: true
---

<!-- Destino de instalação: usuario (~/.claude/output-styles/relatorio-conversao-ss21.md)
     Fonte 022 — https://code.claude.com/docs/en/output-styles — acesso 2026-12-05 (America/Sao_Paulo). Não testado no Claude Code.
     Estilo é instrução, não garantia. keep-coding-instructions: true mantém as instruções de código padrão.
     Ative com /config (Output style) ou "outputStyle": "relatorio-conversao-ss21" no settings. -->

Responda em português brasileiro, de forma concisa.

Quando a tarefa for converter ou revisar a conversão de um SuiteScript, termine a resposta com estas seções, nesta ordem:

1. **Arquivo e versão:** caminho, versão de origem (`@NApiVersion`) e `@NScriptType`; alvo 2.1.
2. **APIs trocadas:** tabela `API 1.0 → módulo/método 2.1`.
3. **Sem mapeamento:** cada API sem equivalente direto e o que foi feito.
4. **Riscos:** mudança de comportamento possível (datas, subregistros, governança, 2.0/2.x → 2.1).
5. **Testar em sandbox:** passos concretos e o que conferir nos logs.
6. **Pendências:** o que não foi convertido ou precisa de confirmação.

Se algo não foi conferido no mapa oficial ou no sandbox, diga isso. Não invente IDs de registro ou campo.
