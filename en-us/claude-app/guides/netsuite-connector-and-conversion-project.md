# NetSuite connector (MCP) and a conversion project in the Claude app

**Install destination:** `configuracoes` (the connector) and `app-claude` (the conversion project; web or Claude Desktop).

<!-- Source 023. Accessed 2026-12-05 20:01 (America/Sao_Paulo).
     - https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_0714082142.html (connect)
     - https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_4160616848.html (FAQ)
     - https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_143403258.html (Standard Tools)
     - https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0611102646.html (skills in the app)
     - https://code.claude.com/docs/en/mcp (Claude Code)
     Status: NOT tested (no NetSuite account in this session). pt-BR: claude-app/guias/conector-netsuite-e-projeto-de-conversao.md -->

The NetSuite AI Connector Service is Oracle's official MCP server. For SuiteScript conversion, use it to **look up** real record and field IDs in the sandbox instead of letting Claude guess.

## Before connecting (in the NetSuite account, preferably a sandbox)

1. Enable Server SuiteScript, OAuth 2.0 and REST Web Services.
2. Install the Standard Tools SuiteApp ([install](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0902023450.html)).
3. Create a **dedicated, non-Administrator role** with the MCP Server Connection, OAuth 2.0 Access Tokens and REST Web Services permissions, and minimal record access. The Administrator role is not supported.

> **Warning:** the Standard Tools can **create, update and transform records**, not just read. Their reach is the role's. Use the dedicated role, prefer a sandbox and read every write call before approving.

## Connect in the Claude app

- With the connector: search and tools › **Add connectors** › NetSuite AI connector, with your account URL.
- Or as a custom connector: **Settings › Connectors › Add custom connector**.
- URL: Oracle's connect page shows `https://<accountid>.suitetalk.api.netsuite.com/services/mcp/v1/suiteapp/com.netsuite.mcpstandardtools`; the FAQ says to use `https://<accountid>.suitetalk.api.netsuite.com/services/mcp/v1/all` and that without `/all` the connection shows as disconnected. Try `/all` first.
- On the first connection, NetSuite creates an integration record (Setup › Integration › Manage Integrations); it may stay pending until you enable it.
- The service is free; the AI client may need a paid plan (the FAQ names Claude Pro).

### Connector skills (optional)

Turn on code execution (Settings › Capabilities; on team plans, the organization owner), then Customize › Skills › + Create skill and upload the skill ZIP. Oracle's connector skills are `netsuite-ai-connector-instructions` and `netsuite-finance-analyst` (financial analysis, not conversion). Uploaded skills are private until you share them.

## In Claude Code (same server)

```bash
claude mcp add --transport http netsuite https://<accountid>.suitetalk.api.netsuite.com/services/mcp/v1/all
```

Then run `/mcp` to complete OAuth. Without `--scope`, it goes to local scope (only you, in this project). Not tested; Oracle's FAQ does not name Claude Code.

## Conversion project in the app

1. Create a Project only for conversion, with memory isolated from the rest of the account (guide [`projects-isolated-memory.md`](projects-isolated-memory.md), source 014).
2. In the project instructions: target always SuiteScript 2.1; order structure → calls via the official map → unmapped APIs → script record → validation → sandbox; never guess IDs; never change production.
3. As project knowledge, the checklist of the `convert-suitescript-21` skill (source 021) and the [official 1.0 → 2.x map](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4752722762.html).
4. Turn the NetSuite connector on only when you need to look up metadata in the sandbox.

## How to test

In the sandbox, with the dedicated role: connect, ask for a read-only SuiteQL query (e.g. the fields of a record type) and check whether the app asks for approval. Note which URL worked and whether the integration record had to be enabled. Do not ask for writes.
