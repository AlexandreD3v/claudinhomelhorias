# Research in the Claude app

**Install destination:** `app-claude` (web, Claude Desktop or Claude Mobile).

<!-- Source 016. Accessed 2026-12-02 14:17 (America/Sao_Paulo).
     - https://support.claude.com/en/articles/11088861-use-research-on-claude (article date: October 30, 2026)
     Status: NOT tested in the Claude app. pt-BR: claude-app/guias/usar-research.md -->

With Research, Claude investigates your question in depth: multiple searches that build on each other, deciding what to look into next based on what it finds, exploring angles and working through open questions systematically. Use it when the question deserves investigation, not for a single fact.

## Requirements

- Paid plan: Pro, Max, Ultra, Team or Enterprise.
- **Web search turned on** (required).
- Team/Enterprise: if your admin turned off both models Research uses for your role, it won't work.

## Turn it on

1. “+” button at the bottom left of the chat box → **Research**.
2. A blue indicator appears. Click it again to turn it off.

If Claude doesn't seem to research, ask: “Claude, please use the research tool to…”.

## What it uses

- The web and connected tools: Google Workspace (Gmail, Calendar, Docs) and the connectors turned on for the chat.
- **Caution:** during Research, Claude uses connector tools **without asking for approval each time**. Turn on only connectors you accept it using that way.
- **Mobile:** web only. Connectors are skipped **with no warning**. To include them, start Research on the web or in Desktop.
- It doesn't use tools from local MCP servers configured in Claude Desktop.
- Model: the article says it runs on Claude Opus 5.5, falling back to Claude Opus 4.8, regardless of the model selected for the chat.

## Cost

Same limits as a normal conversation, but it uses them faster (many sources, long answer).

## How to test (when testing)

1. Turn on web search and Research, ask an open question and watch the chained searches.
2. With a connector on, compare web/Desktop and mobile: on mobile it should not use the connector.

Not tested in this checkout.
