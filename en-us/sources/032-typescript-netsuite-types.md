# Source 032 — TypeScript types for SuiteScript 2.1 and the "edit the .ts, never the compiled JS" rule

- **URL:** https://github.com/headintheclouddev/typings-suitescript-2.1
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** headintheclouddev/typings-suitescript-2.1 (comunitário, MIT) + Seamset (layout ts/, comunitário)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/032-typescript-netsuite-types.md`](../../fontes/032-typescript-netsuite-types.md)

## Summary

The `@hitc/netsuite-types` types (2026.2.11, MIT) describe the 2.1 APIs, which cuts signature errors. Seamset suggests writing in `ts/` and compiling to `FileCabinet/SuiteScripts/`. Here it becomes a `PreToolUse` hook (011 pattern) that, only in a project with `tsconfig.json`, blocks edits to `.js` in the compiled folder.

## What was read

- [typings-suitescript-2.1](https://github.com/headintheclouddev/typings-suitescript-2.1): npm package `@hitc/netsuite-types`.
- [Seamset](https://seamset.com/guides/ai-suitescript-development) (community): `ts/` → compiled layout.

## Actionable insights

### Insight 1 — edit only the source

- **Action:** install the types and the hook in a TypeScript project
- **When it matters:** SDF projects in TypeScript
- **Artifact type:** hook + settings block
- **Install destination:** project
- **Source section:** 011 hook pattern; hooks docs
- **Checked against official docs:** yes for the hook; types and layout are community

## Artifacts produced

- [`en-us/claude/hooks/protect-compiled-js.sh`](../claude/hooks/protect-compiled-js.sh) + [`protect-compiled-js-block.json`](../claude/hooks/protect-compiled-js-block.json) (project; tested with simulated JSON)

## Conflicts

- **TypeScript × plain JavaScript:** types help Claude but change the build. Adopt only if the team wants to compile.
- **Which types package:** there are alternatives (`@btonasse/suitescript-types`, `suitescript-types`); pick one.

## Open items

Test on a real TypeScript project; set `COMPILED_DIR` if your `outDir` differs.
