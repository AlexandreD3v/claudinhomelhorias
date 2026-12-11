# Plugin and marketplace skeleton (source 063)

**Install destination:** `repo` (a change to the repository itself, **not applied yet**). Nothing here is read by Claude Code: the files sit outside `.claude-plugin/` on purpose, so the repository doesn't become a live marketplace before a decision.

Sources: [Create a marketplace](https://code.claude.com/docs/en/plugins/create-marketplace), [Plugin components](https://code.claude.com/docs/en/plugins/components), [Marketplace reference](https://code.claude.com/docs/en/plugins/marketplace-reference). Status: parcial, not tested. pt-BR original: `claude/opcional/plugin-esqueleto/`.

## What it would be

- `.claude-plugin/marketplace.json` at the repository root ([`marketplace.example.json`](marketplace.example.json)): requires `name`, `owner` and `plugins` (each with `name` and `source`).
- `plugins/claudinho-suitescript/.claude-plugin/plugin.json` ([`plugin.example.json`](plugin.example.json)), plus `skills/`, `agents/`, `hooks/hooks.json` (commands using `${CLAUDE_PLUGIN_ROOT}`) and `output-styles/` copied from `claude/`.
- Users run: `/plugin marketplace add AlexandreD3v/claudinhomelhorias` and `/plugin install claudinho-suitescript@claudinhomelhorias`.
- Validate first: `claude plugin validate <folder>`.

## What stays out of the plugin

- **`.claude/rules/` rules with `paths`:** the components page lists skills, commands, agents, hooks, MCP, LSP, executables, output styles and more, but not rules.
- **CLAUDE.md snippets** (`claude/snippets/`): still pasted by hand.
- **Settings fragments** (`deny`, `statusLine`, `autoCompactWindow`…): still merged by hand.

## Side effects

- Plugin skills get a namespace: `/claudinho-suitescript:review-suitescript-governance`. The names in `USAGE.md` would change.
- pt and en in one plugin would load both versions together (see "Isolate the two versions" in `USAGE.md`); safer is one plugin per language.
- The entry `name` in `marketplace.json` must match the `name` in `plugin.json`.

This is a repository-structure decision: treat it as its own project.
