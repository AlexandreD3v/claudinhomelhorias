---
paths:
  - "**/FileCabinet/SuiteScripts/**/*.js"
  - "**/FileCabinet/SuiteScripts/**/*.ts"
---

<!--
Install destination: project
  Values: project = .claude/rules/  |  user = ~/.claude/rules/
  The only frontmatter field Claude Code reads in a rule is `paths`. Adjust the globs to your SDF project layout.
Source: 026 — https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_N3351480.html ; https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_157072844224.html ; https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4460387617.html — accessed 2026-12-11 (America/Sao_Paulo)
-->

# SuiteScript governance

- Before writing, state the script type and its unit limit; cost it with the official table, not from memory (skill `review-suitescript-governance`).
- No `record.load` + `save` inside a loop; for a few fields, `record.submitFields`.
- Large or unknown volume goes to Map/Reduce. 2.1 has no yield/recovery point.
- Long processing checks `getRemainingUsage()` before the limit.
- Log level ERROR/EMERGENCY in production; filter the execution context in User Events.
