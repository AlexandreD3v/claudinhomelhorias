---
paths:
  - "**/FileCabinet/SuiteScripts/**/*.js"
  - "**/FileCabinet/SuiteScripts/**/*.ts"
---

<!--
Destino de instalação: projeto
  Valores: projeto = .claude/rules/  |  usuario = ~/.claude/rules/
  O único campo de frontmatter que o Claude Code lê numa regra é `paths`. Ajuste os globs ao layout do seu projeto SDF.
Fonte: 040 — https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_157960491275.html ; https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/subsect_0804041928.html ; https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4486596158.html — acesso 2026-12-11 (America/Sao_Paulo)
Peculiaridades de sintaxe SuiteQL citadas pela Seamset (comunitário) NÃO entram aqui: não foram conferidas na doc da Oracle.
-->

# Consultas SuiteScript

- Para dados brutos, prefira SuiteQL ou `N/query` a `record.load` em laço; use parâmetros ligados (`?`), não concatenação.
- Uma consulta combinada em vez de uma por registro; evite OR ou UNION gigantes.
- `query.runSuiteQLPaged`/`runPaged`: `ORDER BY` único e inequívoco; `pageSize` entre 5 e 1000 (padrão 50); no máximo 1000 páginas; até 100.000 resultados sem SuiteAnalytics Connect.
- `search.runPaged` para buscas salvas grandes; confira o custo em unidades na tabela oficial.
- Informe `customScriptId` nas consultas para rastrear desempenho.
- Em client script, limite as requisições simultâneas (a Oracle fala em 4 a 8).
