<!--
Install destination: project (./CLAUDE.md at the root of the NetSuite/SDF project)
Source: 022 — https://code.claude.com/docs/en/best-practices — accessed 2026-12-05 (America/Sao_Paulo)
Process content: source 021 (Oracle Help Center). pt-BR original: claude/snippets/claude-md-conversao-suitescript.md. Not tested in Claude Code.
When to use: a repository where you convert SuiteScript to 2.1. Paste the block below into CLAUDE.md. It is short on purpose
(the docs ask for CLAUDE.md under ~200 lines) and points to the rule and the hook instead of repeating them. Block HTML comments
like this one are stripped before the content reaches Claude.
-->

## SuiteScript conversion

- Target is always SuiteScript 2.1. Never leave `nlapi*`/`nlobj*` in a 2.1 file.
- Order: structure (JSDoc, `define`, return) → calls via the official map → unmapped APIs → script record → validation → sandbox test.
- Official 1.0 → 2.x map: https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4752722762.html (not 1:1).
- Per-file conventions: `.claude/rules/suitescript-21-rules.md`. Blocking 1.0 in 2.1: the `block-nlapi-in-21` hook.
- Do not invent record or field IDs; check the sandbox or Oracle's reference skill.
- Never change production; sandbox only. A clean conversion is not a functional test.
- Batch progress in `HANDOFF.md` (converted scripts, pending ones, risks).
