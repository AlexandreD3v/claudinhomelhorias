# Source 065 — typescript-lsp plugin: diagnostics and go-to-definition in .ts and .js

- **URL:** https://github.com/anthropics/claude-plugins-official/tree/main/plugins/typescript-lsp
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Anthropic (claude-plugins-official, typescript-lsp) + documentação oficial (code intelligence)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/065-anthropic-typescript-lsp.md`](../../fontes/065-anthropic-typescript-lsp.md)

## Summary

The `typescript-lsp` plugin connects the TypeScript language server to Claude Code: live diagnostics, go to definition and find references in `.ts`, `.tsx`, `.js`, `.jsx`, `.mts`, `.cts`, `.mjs`, `.cjs`. Claude catches type errors from its own edits and reads fewer whole files. It helps SuiteScript `.js` files and the source 032 types.

## What was read

- [README](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/typescript-lsp): extensions, `npm install -g typescript-language-server typescript`.
- [Code intelligence](https://code.claude.com/docs/en/plugins/code-intelligence): `/plugin install typescript-lsp@claude-plugins-official`, server starts on first edit, doesn't run in cloud sessions.

## Actionable insights

### Insight 1 — typescript-lsp plugin: diagnostics and go-to-definition in .ts and .js

- **Action:** install the server and the plugin
- **When it matters:** a JavaScript or TypeScript project, SuiteScript included
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Code intelligence; README
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/use-typescript-lsp/SKILL.md`](../claude/skills/use-typescript-lsp/SKILL.md) (user)

## Conflicts

- **Global install:** needs global `typescript-language-server` and `typescript` via npm.
- **Cloud:** in cloud sessions the language server doesn't start.

## Open items

Install and check a diagnostic in a SuiteScript `.js` with the source 032 types.
