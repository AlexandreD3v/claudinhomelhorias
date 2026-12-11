---
name: understand-mcp-tool-search
description: >
  Explains MCP tool search: only names and instructions load at start,
  definitions on demand; when it is off and the effect on context.
when_to_use: >
  When the user asks how many MCP servers to keep, why a slow server delays
  things, or about ENABLE_TOOL_SEARCH.
argument-hint: ""
metadata:
  destination: user
  source: "064"
  url: "https://code.claude.com/docs/en/mcp"
  accessed: "2026-12-11"
  mirror-of: entender-tool-search-mcp
---

# understand-mcp-tool-search

Source: [MCP › Scale with MCP tool search](https://code.claude.com/docs/en/mcp) (**partial read**).

- With tool search, only tool names and server instructions load at start; definitions come when Claude needs them. Adding servers costs little context.
- It is on by default on current models; on older models (and some deployments), everything loads upfront.
- `ENABLE_TOOL_SEARCH=false` turns it off. Without tool search, Claude uses another tool to wait for servers and is **not** told about a failed server.
- With tool search, a server that finishes connecting mid-turn is available in the same turn.

To see the effect: `/context` shows the MCP tools category.
