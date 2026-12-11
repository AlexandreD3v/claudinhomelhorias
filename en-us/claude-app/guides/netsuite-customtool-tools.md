# Your own tools (CustomTool) for the NetSuite connector

**Install destination:** `app-claude` (this guide); the code goes in an SDF project (`projeto`).

<!-- Source 041. Accessed 2026-12-11 17:59 (America/Sao_Paulo).
     - https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_162020236.html (creation workflow)
     - https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_1185045525.html (Custom Tool script type)
     Status: NOT tested. Oracle's code is not copied here: follow the pages.
     pt-BR original: claude-app/guias/ferramentas-customtool-netsuite.md -->

## What it is for

The NetSuite MCP connector (source 023) ships standard tools that **can create and change records**. Instead of allowing those, you can write your own read-only tools and expose only them to Claude.

## How it works (per Oracle)

- A SuiteScript 2.1 script with `@NScriptType CustomTool`; async entry points; JSON input and output schema (JSON-RPC style).
- An SDF **`toolset`** object (scriptid prefix `custtoolset`) with `exposetoaiconnector="T"` to show up in the connector.
- The old `tool` object will be deprecated in NetSuite 2027.1 and, since the September 2026 release, can't be deployed: use `toolset`.
- `N/http`, `N/https`, `N/llm` and `N/sftp` don't work in a custom tool.
- After deploy, the file can't be edited in the File Cabinet; change it through SDF.
- Reach is still limited to the connected user's role.

## Step by step

1. In a sandbox SDF project, follow [Oracle's workflow](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_162020236.html) to create the script and the `toolset`.
2. Write read-only tools only (parameterized SuiteQL query, reading one record).
3. Deploy (a person; see source 024) and check in the app (Settings › Connectors) that the tools show up.
4. Turn off the standard write tools in the app, if your plan lets you choose tools per connector.

## Limits

- Requires SDF and deploy knowledge; it is not an app feature as such.
- Not tested in this session (no NetSuite account).
