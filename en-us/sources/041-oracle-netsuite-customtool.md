# Source 041 — Your own read-only tools for the NetSuite connector with CustomTool and toolset

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_162020236.html
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Oracle NetSuite Help Center (Custom Tool: fluxo e tipo de script)
- **Tema:** ambos
- **Status:** parcial
- **pt-BR original:** [`fontes/041-oracle-customtool-netsuite.md`](../../fontes/041-oracle-customtool-netsuite.md)

## Summary

Instead of allowing the connector's standard tools, which write, Oracle lets you create your own tools with `CustomTool` scripts packaged in an SDF `toolset` object exposed to the connector. The guide sums up the workflow and restrictions and points to the pages; no Oracle code was copied.

## What was read

- [Creation workflow](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_162020236.html): `toolset`, `custtoolset`, `exposetoaiconnector="T"`, deprecated `tool` object.
- [Script type](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_1185045525.html): `@NScriptType CustomTool`, async entry points, unsupported modules, no File Cabinet edits after deploy.

## Actionable insights

### Insight 1 — expose only reads to Claude

- **Action:** create read-only tools in a `toolset` in the sandbox
- **When it matters:** when the 023 connector is used for queries
- **Artifact type:** app guide
- **Install destination:** app-claude (guide); project (SDF code)
- **Source section:** Oracle (two pages)
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude-app/guides/netsuite-customtool-tools.md`](../claude-app/guides/netsuite-customtool-tools.md) (app-claude)

## Conflicts

- **Standard × own tools:** standard tools come ready and write; your own need SDF and deploy, but limit Claude to reads.
- **`tool` × `toolset`:** older material uses the `tool` object; Oracle says it can't be deployed since September 2026.

## Open items

Create a read-only tool in a sandbox and check how it shows up in the app and in Claude Code.
