# Fonte 040 — Consultas paginadas em SuiteScript: SuiteQL, N/query e N/search

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_157960491275.html
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Oracle NetSuite Help Center (SuiteQL paginado, boas práticas de consulta, Search.runPaged)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Três páginas da Oracle dão as regras de consulta: preferir SuiteQL/`N/query` com parâmetros ligados, uma consulta combinada, `customScriptId`, e os limites do `runPaged` (`ORDER BY` único, `pageSize` 5–1000, 1000 páginas, 100.000 resultados sem SuiteAnalytics Connect). Vira uma regra com `paths`.

## O que foi lido

- [SuiteQL paginado](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_157960491275.html): limites de página e resultado; 10 unidades.
- [Boas práticas de consulta](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/subsect_0804041928.html): SuiteQL/N/query, parâmetros ligados, `customScriptId`, 4 a 8 requisições no client, sem OR/UNION gigantes.
- [Search.runPaged](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4486596158.html): 5 unidades.

## Insights acionáveis

### Insight 1 — consultar em lote, paginado

- **Ação:** instalar a regra no projeto
- **Quando importa:** scripts que leem muitos registros
- **Tipo de artefato:** regra
- **Destino de instalação:** projeto
- **Seção de origem:** Oracle (três páginas)
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/rules/consultas-suitescript.md`](../claude/rules/consultas-suitescript.md) (projeto)

## Conflitos

- **Peculiaridades do SuiteQL:** a Seamset (comunitário) cita restrições de sintaxe (`WITH`, `||`, `TO_DATE`); não conferi na doc da Oracle, então ficaram fora da regra.
- **SuiteQL × busca salva:** a Oracle prefere SuiteQL/N/query para dados brutos, mas busca salva continua válida quando já existe e é mantida por usuários.

## Pendências

Conferir na doc da Oracle as restrições de sintaxe SuiteQL antes de acrescentá-las.
