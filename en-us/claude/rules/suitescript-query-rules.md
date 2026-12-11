---
paths:
  - "**/FileCabinet/SuiteScripts/**/*.js"
  - "**/FileCabinet/SuiteScripts/**/*.ts"
---

<!--
Install destination: project
  Values: project = .claude/rules/  |  user = ~/.claude/rules/
  The only frontmatter field Claude Code reads in a rule is `paths`. Adjust the globs to your SDF project layout.
Source: 040 — https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_157960491275.html ; https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/subsect_0804041928.html ; https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4486596158.html — accessed 2026-12-11 (America/Sao_Paulo)
SuiteQL syntax quirks cited by Seamset (community) are NOT included: they were not checked against Oracle's docs.
-->

# SuiteScript queries

- For raw data, prefer SuiteQL or `N/query` over `record.load` in a loop; use bound parameters (`?`), not concatenation.
- One combined query instead of one per record; avoid huge OR or UNION.
- `query.runSuiteQLPaged`/`runPaged`: a unique, unambiguous `ORDER BY`; `pageSize` between 5 and 1000 (default 50); at most 1000 pages; up to 100,000 results without SuiteAnalytics Connect.
- `search.runPaged` for large saved searches; check the unit cost in the official table.
- Set `customScriptId` on queries to track performance.
- In client scripts, limit concurrent requests (Oracle says 4 to 8).
