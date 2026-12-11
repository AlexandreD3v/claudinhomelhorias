# Source 064 — MCP tool search: tool definitions loaded on demand

- **URL:** https://code.claude.com/docs/en/mcp
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (MCP › Scale with MCP tool search)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/064-anthropic-mcp-tool-search.md`](../../fontes/064-anthropic-mcp-tool-search.md)

## Summary

With tool search (default on current models), only tool names and MCP server instructions enter at session start; definitions load when Claude needs them. That lowers the cost of having several servers. Without tool search (`ENABLE_TOOL_SEARCH=false` or older models), everything loads upfront and connection failures are not reported to Claude. I read only the tool search parts. **Partial read** of the source.

## What was read

- [MCP › Scale with MCP tool search](https://code.claude.com/docs/en/mcp): deferred definitions, supported models, `ENABLE_TOOL_SEARCH`, behavior with a slow or failed server.

## Actionable insights

### Insight 1 — MCP tool search: tool definitions loaded on demand

- **Action:** consider the context effect before adding MCP servers
- **When it matters:** many MCP servers or a slow server
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** MCP › Scale with MCP tool search
- **Checked against official docs:** partial: tool search mentions only

## Artifacts produced

- [`en-us/claude/skills/understand-mcp-tool-search/SKILL.md`](../claude/skills/understand-mcp-tool-search/SKILL.md) (user)

## Conflicts

- **Complements 006:** skills over MCP (006) and tool search are about context; this is about tool loading.
- **Partial read:** I didn't read the whole section or the output-limit and timeout variables.

## Open items

Read the whole section and the MCP output/timeout variables.
