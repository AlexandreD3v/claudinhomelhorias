---
name: converter-suitescript-21
description: >
  Checklist oficial da Oracle para converter SuiteScript 1.0 (ou 2.0/2.x)
  em SuiteScript 2.1: estrutura (JSDoc, define, retorno), chamadas pelo
  mapa de APIs, APIs sem mapeamento, registro de script, validação e teste
  em sandbox. Use ao converter um script NetSuite, com ou sem o plugin da
  Oracle.
when_to_use: >
  O usuário pede para converter, migrar ou revisar a conversão de um
  SuiteScript para 2.1, ou pergunta o equivalente 2.1 de uma chamada
  nlapi*/nlobj*.
argument-hint: "[arquivo]"
metadata:
  destino: usuario
  fonte: "021"
  url: "https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098641577.html"
  acesso: "2026-12-05"
---

# converter-suitescript-21

Alvo: **SuiteScript 2.1**, sempre. Um script 2.1 não pode chamar APIs 1.0 (Oracle).

## Antes

- Anote a versão atual (`@NApiVersion`), o tipo de script e os pontos de entrada.
- Script de servidor em 2.0/2.x: teste em sandbox as preferências de execução 2.1 da conta antes de trocar a anotação.
- Não traduza de memória. Consulte o [mapa oficial 1.0 → 2.x](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4752722762.html) (não é 1:1) para cada `nlapi*`/`nlobj*`. Se o plugin da Oracle estiver instalado, use `explain` (skill `usar-plugin-suitecloud`).

## Ordem

1. **Estrutura:** bloco JSDoc com `@NApiVersion 2.1` e `@NScriptType` do **mesmo** tipo; `define([...módulos N/...], (...) => { ... return { pontoDeEntrada }; })`.
2. **Chamadas:** troque cada API 1.0 pelo módulo `N/` do mapa. Em 2.x os parâmetros vão num objeto de opções.
3. **APIs sem mapeamento** ([lista oficial](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098633600.html)): data/hora via `N/format`; `nlapiEncrypt` via `N/crypto` + `N/encode`; yield/recovery deixa de existir; `setLineItemValues` vira `Sublist.setSublistValue` por linha; subregistros funcionam diferente e são salvos com o registro pai; importação CSV via `N/task`; cabeçalhos HTTP no lugar de `setContentType`/`setEncoding`; substituição de credenciais é manual. Registre cada caso.
4. **Registro de script:** envie o arquivo e atualize o registro de script (versão da API 2.1). Preserve IDs de script e o comportamento dos deployments.
5. **Validação:** nenhum `@NApiVersion 1.0/2.0/2.x` restante; nenhum `nlapi*`/`nlobj*`; sintaxe e projeto conferidos.
6. **Sandbox:** teste funcional; logs sem erro de 2.1. Conversão sem erro não autoriza mudar produção.

## Ao terminar, informe

APIs trocadas (de → para), APIs sem mapeamento e o que foi feito, riscos, e o que testar em sandbox.

Fonte: 021 (Oracle Help Center: conversão, mapa de APIs, sem mapeamento, diferenças, transição). Não testado num script real.
