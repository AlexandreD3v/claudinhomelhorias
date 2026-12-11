# Source 026 — SuiteScript governance (usage units): cost it before writing

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_N3351480.html
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Oracle NetSuite Help Center (limites, custo por API, desempenho) + Amit Kothari (análise comunitária)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/026-oracle-governanca-suitescript.md`](../../fontes/026-oracle-governanca-suitescript.md)

## Summary

Three official Oracle pages give the unit limit per script type, the cost of each method and the performance practices. Amit Kothari's article shows Claude writes code that passes a small test and blows governance with volume, and recommends asking for governance from the first message. They become a checklist skill and a short `paths` rule.

## What was read

- [Limits](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_N3351480.html): scheduled 10,000 units; User Event, Suitelet, client and mass update 1,000; Map/Reduce per stage invocation.
- [API cost](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_157072844224.html): cost varies by record category (e.g. `record.save`/`delete` on a transaction 20; `email.send` 20).
- [Performance](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4460387617.html): use 2.1 for all scripts; target times; log level; run as admin only if needed; filter context; avoid several saves in afterSubmit.
- [Amit Kothari](https://amitkoth.com/claude-netsuite-suitescript/) (community): governance trap, `submitFields`, Map/Reduce.

## Actionable insights

### Insight 1 — cost it before writing

- **Action:** use the skill when converting and install the rule in the project
- **When it matters:** any script with a loop over records, scheduled, or unknown volume
- **Artifact type:** skill + rule
- **Install destination:** user (skill); project (rule)
- **Source section:** Oracle: Governance and Limits, API Governance, Performance
- **Checked against official docs:** yes, all three pages; the numbers stay in the tables, the skill says to check them

## Artifacts produced

- [`en-us/claude/skills/review-suitescript-governance/SKILL.md`](../claude/skills/review-suitescript-governance/SKILL.md) (user)
- [`en-us/claude/rules/suitescript-governance-rules.md`](../claude/rules/suitescript-governance-rules.md) (project)

## Conflicts

- **Fixed numbers × table:** the community article quotes values; Oracle changes cost by record category. The skill says to open the table instead of repeating numbers.
- **2.0/2.x × 2.1:** the performance page says to update everything to 2.1; legacy 2.0 scripts may have a reason to stay (see source 021).

## Open items

Test the skill on a real conversion and compare the estimate with the usage measured in the sandbox.
