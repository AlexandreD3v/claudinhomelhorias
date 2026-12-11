# Source 029 — ESLint with eslint-plugin-suitescript as deterministic feedback (PostToolUse hook)

- **URL:** https://github.com/acdvs/eslint-plugin-suitescript
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** acdvs/eslint-plugin-suitescript (comunitário, MIT) + documentação oficial de hooks
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/029-eslint-plugin-suitescript.md`](../../fontes/029-eslint-plugin-suitescript.md)

## Summary

`eslint-plugin-suitescript` (3.0.0, MIT) checks `@NApiVersion`/`@NScriptType`, entry point interfaces, `N/` module names and globals. With a `PostToolUse` hook, every `.js`/`.ts` write goes through the project's ESLint; if it fails, exit 2 sends the error to Claude, which fixes it right away. The hook installs nothing: it uses the project's `node_modules/.bin/eslint` if present.

## What was read

- [Plugin README](https://github.com/acdvs/eslint-plugin-suitescript) (community): ESLint ≥ 9, flat config (`eslint.config.js`), annotation and entry point rules; the README says "SuiteScript v1/v2".
- [Hooks](https://code.claude.com/docs/en/hooks): `PostToolUse` exit 2 shows stderr to Claude; the tool already ran.
- Biome alternative: [https://github.com/nemchik/biome-plugin-suitescript](https://github.com/nemchik/biome-plugin-suitescript) (Biome ≥ 2.6.4, Node ≥ 24; community).

## Actionable insights

### Insight 1 — lint errors go back to Claude at once

- **Action:** install ESLint + plugin in the project (devDependency) and the hook
- **When it matters:** SDF projects with Node
- **Artifact type:** hook + settings block
- **Install destination:** project
- **Source section:** Hooks › exit code 2 per event
- **Checked against official docs:** yes for PostToolUse semantics; the plugin rules are the author's, not Oracle's

## Artifacts produced

- [`en-us/claude/hooks/run-suitescript-eslint.sh`](../claude/hooks/run-suitescript-eslint.sh) + [`run-suitescript-eslint-block.json`](../claude/hooks/run-suitescript-eslint-block.json) (project; tested with a fake ESLint)

## Conflicts

- **"v1/v2" × 2.1:** the plugin README describes SuiteScript v1/v2; check it on your 2.1 code (arrow functions, `const`) before adopting.
- **ESLint × Biome:** the Biome plugin covers the same ground and needs Node ≥ 24; pick one, not both.
- **Entry point source of truth:** this plugin and the templates skill (source 045) both check entry points; when they disagree, Oracle's docs win.

## Open items

Install the plugin in a real project (`npm install --save-dev eslint eslint-plugin-suitescript`) and test the hook in a session.
