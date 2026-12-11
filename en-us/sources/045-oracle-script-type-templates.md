# Source 045 — SuiteScript 2.1 skeletons per script type, with valid tags and entry points

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4387172495.html
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Oracle NetSuite Help Center (Script Types, tags JSDoc, validação de entry point)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/045-oracle-modelos-por-tipo-de-script.md`](../../fontes/045-oracle-modelos-por-tipo-de-script.md)

## Summary

Oracle's pages list the script types, the required JSDoc tags and entry point validation on upload. The skill has minimal skeletons written here (not copied from Oracle) for User Event, Scheduled, Map/Reduce and RESTlet, and points to the pages for the other types.

## What was read

- [Script Types](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4387172495.html).
- [JSDoc tags](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/bridgehead_4387808822.html): `@NApiVersion`, `@NScriptType` required.
- [Entry point validation](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4527904430.html): upload requires at least one valid entry point.

## Actionable insights

### Insight 1 — start from a valid skeleton

- **Action:** use the skill when creating or converting a script
- **When it matters:** every new or converted script
- **Artifact type:** skill
- **Install destination:** user
- **Source section:** Oracle (three pages)
- **Checked against official docs:** yes; the skeletons were written here and not run

## Artifacts produced

- [`en-us/claude/skills/suitescript-21-templates/SKILL.md`](../claude/skills/suitescript-21-templates/SKILL.md) (user)

## Conflicts

- **Skill × lint:** `eslint-plugin-suitescript` (source 029) also validates entry points; pick one as the reference and, when they disagree, Oracle's docs win.

## Open items

Upload the skeletons to a sandbox to confirm they pass validation.
