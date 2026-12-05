# Source 023 — official NetSuite MCP connector (NetSuite AI Connector) in the Claude app and Claude Code

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_0714082142.html
- **Accessed:** 2026-12-05 20:01 (America/Sao_Paulo)
- **Author / site:** Oracle NetSuite Help Center: [connect an AI client](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_0714082142.html), [Standard Tools](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_143403258.html), [install](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0902023450.html), [FAQ](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_4160616848.html) and [connector skills in the Claude app](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0611102646.html). Official Claude Code docs: [MCP](https://code.claude.com/docs/en/mcp).
- **Tema:** ambos
- **Status:** parcial
- **pt-BR original:** [`fontes/023-oracle-conector-mcp-netsuite.md`](../../fontes/023-oracle-conector-mcp-netsuite.md)

## Summary

The NetSuite AI Connector Service is a remote MCP server from Oracle (streamable HTTP, OAuth 2.0 with PKCE). Account prerequisites: Server SuiteScript, OAuth 2.0 and REST Web Services enabled; the Standard Tools SuiteApp installed; a **non-Administrator** role with the MCP Server Connection, OAuth 2.0 Access Tokens and REST Web Services permissions (the Administrator role is not supported). The tools include read-only SuiteQL, reports, saved searches, files and **create, read, update and transform records**. In the Claude app: add the connector (search and tools › Add connectors, or Settings › Connectors › Add custom connector) and, optionally, upload the connector skills. In Claude Code: `claude mcp add --transport http` and authenticate in `/mcp`. For conversion, the use is looking up real record and field IDs in the sandbox instead of inventing them.

## What was read

- The pages above. From the FAQ: client requirements (remote MCP, protocol 2025-06-18, streamable HTTP, OAuth 2.0 with PKCE; “Claude Pro and ChatGPT” named as supported), role and permissions, an integration record created on the first connection (it may stay pending until enabled), a free service (the AI client may need a paid plan) and the warning that without `/all` at the end of the URL the connection shows as disconnected.
- Connector skills in the app: turn on code execution (Settings › Capabilities; on team plans, the organization owner), then Customize › Skills › + Create skill › upload the ZIP. Uploaded skills are private until shared. The skills named are `netsuite-ai-connector-instructions` and `netsuite-finance-analyst`.
- The FAQ mentions a SuiteAnswers page “How to Connect Claude Code to NetSuite Using the NetSuite AI Connector” (login required; not read).

## Actionable insights

### Insight 1 — Connect NetSuite with a dedicated, non-Administrator role (C6)

- **Action:** create a role just for the connector, with only the required permissions and minimal record access, preferably in a **sandbox**. Connect in the Claude app with the NetSuite connector or, in Claude Code, with `claude mcp add --transport http netsuite https://<accountid>.suitetalk.api.netsuite.com/services/mcp/v1/all` and `/mcp` for OAuth.
- **When it matters:** before letting any AI client see real account data.
- **Artifact type:** app guide (plus a Claude Code section in `USAGE.md`)
- **Install destination:** `configuracoes` (connector) and `app-claude` (guide)
- **Source section:** FAQ (role, permissions, URL), connect page (claude.ai path), Standard Tools (writes).
- **Checked against official docs:** yes (Oracle; and Claude Code's MCP docs for the command). Not tested: no NetSuite account in this session.

### Insight 2 — An app project dedicated to conversion (C9)

- **Action:** a claude.ai Project only for conversion, with isolated memory (source 014), the source 021 checklist as project knowledge and the NetSuite connector on only for metadata lookups in the sandbox.
- **When it matters:** for those who convert in the app, not in Claude Code.
- **Artifact type:** app guide
- **Install destination:** `app-claude`
- **Checked against official docs:** the isolated memory mechanism is source 014's; the rest is a composition of official pieces, no new feature.

## Artifacts produced

- `en-us/claude-app/guides/netsuite-connector-and-conversion-project.md` — destination: `app-claude` (connector under `configuracoes`).
- pt-BR original: `claude-app/guias/conector-netsuite-e-projeto-de-conversao.md`.
- The Claude Code part (`claude mcp add` command) is in this guide and in `USAGE.md` / `USO.md`; there is no versioned MCP config file, because the URL depends on the account ID.

## Conflicts

- **The connector can create and change records.** One side: the use here is only looking up metadata (read-only SuiteQL). Other side: the Standard Tools include creating, updating and transforming records, with the reach of the role used. Use a dedicated non-Administrator role (Administrator is not even supported), preferably in a sandbox, and check every write call before approving.
- **`/all` URL × SuiteApp URL.** The connect page shows `…/services/mcp/v1/suiteapp/com.netsuite.mcpstandardtools`; the FAQ says to call `…/services/mcp/v1/all` and that without `/all` the connection shows as disconnected. Both sides are Oracle's; try `/all` first.
- **Supported clients.** The FAQ names “Claude Pro and ChatGPT”; it does not name Claude Code, although it points to a SuiteAnswers article about it (not read). The Claude Code command follows Anthropic's MCP docs and was not tested.
- **Source 006** (skills over MCP): the connector skills arrive by ZIP upload in the app, not through the MCP itself.
- **Source 014:** the project's isolated memory is that one; here it is only applied to conversion.

## Open items

- Not tested: needs a NetSuite (sandbox) account with the SuiteApp, the dedicated role and a connected client. Check which URL works (`/all` or the SuiteApp one) and whether the integration record has to be enabled by hand.
