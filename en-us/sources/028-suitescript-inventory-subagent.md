# Source 028 — SuiteScript inventory subagent before conversion (idea only)

- **URL:** https://code.claude.com/docs/en/sub-agents
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial de subagentes + pacote npm comunitário fairbooks-suitescript-inventory (só como ideia)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/028-subagente-inventario-suitescript.md`](../../fontes/028-subagente-inventario-suitescript.md)

## Summary

Before a batch conversion, a table with each file's version, type and 1.0 calls helps. The npm package `fairbooks-suitescript-inventory` 0.2.0 does something like it, but its repository returned 404 and the author is unknown: **I don't recommend installing it**. Only the idea stays, implemented as a cheap subagent (`haiku`, read-only).

## What was read

- [Subagents](https://code.claude.com/docs/en/sub-agents).
- Package metadata at [https://registry.npmjs.org/fairbooks-suitescript-inventory](https://registry.npmjs.org/fairbooks-suitescript-inventory) (0.2.0, MIT). The listed GitHub repository returned 404; npmjs.com returned 403.

## Actionable insights

### Insight 1 — inventory before converting

- **Action:** run the subagent and paste the table into HANDOFF.md
- **When it matters:** converting several scripts
- **Artifact type:** subagent
- **Install destination:** user
- **Source section:** Sub-agents
- **Checked against official docs:** yes, format; the package was neither read nor audited

## Artifacts produced

- [`en-us/claude/agents/suitescript-inventory-agent.md`](../claude/agents/suitescript-inventory-agent.md) (user; idea only)

## Conflicts

- **Ready package × own subagent:** the package promises the inventory but is 0.x with no reachable repository. The subagent uses only Grep/Glob and depends on no third-party code.

## Open items

Test on a real project. If the package repository comes back, review the code before any use.
