# Source 063 — Package the repository as a plugin and marketplace (skeleton, not applied)

- **URL:** https://code.claude.com/docs/en/plugins/create-marketplace
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (create marketplace, plugin components, marketplace reference)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/063-anthropic-plugin-marketplace.md`](../../fontes/063-anthropic-plugin-marketplace.md)

## Summary

The plugin docs show how a repository becomes a marketplace (`.claude-plugin/marketplace.json`) and what a plugin can ship (skills, agents, hooks, MCP, LSP, output styles and more). That would replace the manual `cp` in `USAGE.md` with `/plugin install`. The skeleton lives in `claude/opcional/`, inactive, because `paths` rules, CLAUDE.md snippets and settings fragments stay outside the plugin.

## What was read

- [Create a marketplace](https://code.claude.com/docs/en/plugins/create-marketplace): required fields, relative `source`, `claude plugin validate`.
- [Plugin components](https://code.claude.com/docs/en/plugins/components): default folders, `plugin.json`, `hooks/hooks.json`, `${CLAUDE_PLUGIN_ROOT}`, skill namespace.
- [Marketplace reference](https://code.claude.com/docs/en/plugins/marketplace-reference): entry fields, `version`.

## Actionable insights

### Insight 1 — install the package with /plugin

- **Action:** decide the structure before enabling; use the skeleton as a starting point
- **When it matters:** once the package stabilizes
- **Artifact type:** guide + manifest skeleton
- **Install destination:** repo
- **Source section:** Plugins (three pages)
- **Checked against official docs:** yes; the skeleton was not validated with `claude plugin validate`

## Artifacts produced

- [`en-us/claude/opcional/plugin-skeleton/`](../claude/opcional/plugin-skeleton/README.md) (repo; README, `plugin.example.json`, `marketplace.example.json`; inactive)

## Conflicts

- **Plugin × manual install:** a plugin gives versioning and updates, but carries no `paths` rules, CLAUDE.md snippets or settings; manual install is still needed for those.
- **Namespace:** plugin skills become `/plugin:skill`, which changes the documented names.
- **pt + en together:** one plugin with both languages repeats the descriptions; one plugin per language avoids that.

## Open items

Decide with Alexandre whether the repository becomes a marketplace; validate with `claude plugin validate` first.
