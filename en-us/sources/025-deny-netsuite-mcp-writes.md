# Source 025 — Deny the NetSuite MCP connector write tools in Claude Code

- **URL:** https://code.claude.com/docs/en/permissions
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial de permissões do Claude Code + Seamset (nomes de ferramenta, comunitário)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/025-negar-escrita-mcp-netsuite.md`](../../fontes/025-negar-escrita-mcp-netsuite.md)

## Summary

Source 023 left open that the NetSuite MCP connector can create and change records. The official permissions docs let you deny an MCP tool by its full name `mcp__<server>__<tool>`. The names `ns_createRecord` and `ns_updateRecord` come only from a community guide, so the fragment ships **inactive**, with a fake server name that matches nothing: **confirm with /mcp before enabling**.

## What was read

- [Permissions](https://code.claude.com/docs/en/permissions): `mcp__<server>__<tool>`, `mcp__<server>__*`; tool-name globs work in deny; an `mcp__` rule with parentheses is skipped.
- [Seamset](https://seamset.com/guides/ai-suitescript-development) (community): names `ns_createRecord`, `ns_updateRecord`, `ns_getRecordTypeMetadata`, `ns_getSuiteQLMetadata`.

## Actionable insights

### Insight 1 — deny writes, keep reads

- **Action:** in `/mcp`, look up the real write tool names; replace the server and names in the fragment; only then merge into `.claude/settings.json`
- **When it matters:** when the NetSuite connector (source 023) is on in Claude Code
- **Artifact type:** settings fragment (inactive)
- **Install destination:** project
- **Source section:** Permissions › MCP
- **Checked against official docs:** yes for the syntax; **no** for the `ns_*` names, which come from a community source

## Artifacts produced

- [`en-us/claude/settings/deny-netsuite-mcp-writes.example.json`](../claude/settings/deny-netsuite-mcp-writes.example.json) (project; inactive until edited)

## Conflicts

- **Tool names:** Seamset lists `ns_createRecord`/`ns_updateRecord`; the Oracle Standard Tools page I could read lists no names. Until checked in `/mcp`, treat them as a guess.
- **Deny the whole server × deny only writes:** `mcp__<server>__*` is safe and official but also removes queries. Denying only writes keeps reads, if the names are right.

## Open items

Check the real names in `/mcp` on an account with the connector, and add any other write tools (record transform etc.).
