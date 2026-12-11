# Source 040 — Paged queries in SuiteScript: SuiteQL, N/query and N/search

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_157960491275.html
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Oracle NetSuite Help Center (SuiteQL paginado, boas práticas de consulta, Search.runPaged)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/040-oracle-consultas-paginadas.md`](../../fontes/040-oracle-consultas-paginadas.md)

## Summary

Three Oracle pages give the query rules: prefer SuiteQL/`N/query` with bound parameters, one combined query, `customScriptId`, and the `runPaged` limits (unique `ORDER BY`, `pageSize` 5–1000, 1000 pages, 100,000 results without SuiteAnalytics Connect). It becomes a `paths` rule.

## What was read

- [Paged SuiteQL](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_157960491275.html): page and result limits; 10 units.
- [Query best practices](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/subsect_0804041928.html): SuiteQL/N/query, bound parameters, `customScriptId`, 4 to 8 client requests, no huge OR/UNION.
- [Search.runPaged](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4486596158.html): 5 units.

## Actionable insights

### Insight 1 — query in bulk, paged

- **Action:** install the rule in the project
- **When it matters:** scripts that read many records
- **Artifact type:** rule
- **Install destination:** project
- **Source section:** Oracle (three pages)
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/rules/suitescript-query-rules.md`](../claude/rules/suitescript-query-rules.md) (project)

## Conflicts

- **SuiteQL quirks:** Seamset (community) lists syntax restrictions (`WITH`, `||`, `TO_DATE`); I did not check them in Oracle's docs, so they stayed out of the rule.
- **SuiteQL × saved search:** Oracle prefers SuiteQL/N/query for raw data, but a saved search is still valid when it exists and users maintain it.

## Open items

Check SuiteQL syntax restrictions in Oracle's docs before adding them.
