# Source 016 — Research in the Claude app

- **URL:** https://support.claude.com/en/articles/11088861-use-research-on-claude
- **Accessed:** 2026-12-02 14:17 (America/Sao_Paulo)
- **Author / site:** Claude Help Center (Anthropic), “Use research on Claude” (dated October 30, 2026). No individual author.
- **Tema:** claude-app
- **Status:** parcial
- **pt-BR original:** [`fontes/016-oficial-research.md`](../../fontes/016-oficial-research.md)

## Summary

Research runs multiple chained searches and decides the next step on its own. Paid plans, web, Desktop or mobile; requires web search on; turned on in “+” (blue indicator). It uses the web and the connectors turned on for the chat, and uses connector tools without asking for approval each time. On mobile, web only, with no sign the connectors were skipped. It doesn't use local Desktop MCP. Same usage limits, but consumed faster.

## What was read

- Help Center “Use research on Claude” (whole page, with the model and limits FAQ).

## Actionable insights

### Insight 1 — Turn Research on only when it pays off, and mind the connectors

- **Action:** turn on web search and Research for open questions; turn off connectors you don't want used without approval; to use connectors, start on the web or in Desktop.
- **When it matters:** research across many sources, or with internal data via a connector.
- **Artifact type:** guide
- **Install destination:** app-claude
- **Source section:** “Enable or disable research”, “Use research”, FAQ
- **Checked against official docs:** yes

## Artifacts produced

- `en-us/claude-app/guides/use-research.md` — destination: `app-claude`. US English mirror of `claude-app/guias/usar-research.md`.

## Conflicts between sources

- No official conflict. Automatic connector approval is documented behavior, not a conflict. Source 006 covers skills/Tasks/Elicitation over MCP, not Research. The tips list said incognito accepts Research; the incognito article only says that, with the new experience, Claude can't create files or run code there, so the guide claims nothing about Research in incognito.

## Open items

- **Not yet tested in the app.** See “How to test” in the guide.
