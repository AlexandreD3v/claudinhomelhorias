# Source 037 — A lessons-learned file ("mistakes we don't repeat") imported into CLAUDE.md

- **URL:** https://www.linkedin.com/posts/florencia-meil%C3%A1n-65b74512_claudecode-ai-netsuitedev-activity-7424098385919401984-Bk4E
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Florencia Meilán (PM da Oracle NetSuite, post no LinkedIn) + documentação oficial de memória
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/037-licoes-aprendidas.md`](../../fontes/037-licoes-aprendidas.md)

## Summary

Florencia Meilán describes a lessons file Claude updates when it makes a mistake, and treats CLAUDE.md as code: if Claude ignores a rule, the file is too long; if it asks something already written, the sentence is ambiguous. The memory docs ask for a short CLAUDE.md and allow importing files with `@`. It becomes a CLAUDE.md snippet that imports `lessons-learned.md`.

## What was read

- [Post](https://www.linkedin.com/posts/florencia-meil%C3%A1n-65b74512_claudecode-ai-netsuitedev-activity-7424098385919401984-Bk4E) (Feb 2, 2026, read via search): lessons file, CLAUDE.md as code.
- [Memory](https://code.claude.com/docs/en/memory): CLAUDE.md under ~200 lines; import with `@path`.

## Actionable insights

### Insight 1 — lessons outside CLAUDE.md

- **Action:** paste the snippet and create `lessons-learned.md`
- **When it matters:** when the same mistake returns across sessions
- **Artifact type:** CLAUDE.md snippet
- **Install destination:** project
- **Source section:** Memory › imports, size
- **Checked against official docs:** yes for import and size; the practice is personal

## Artifacts produced

- [`en-us/claude/snippets/claude-md-lessons-learned.md`](../claude/snippets/claude-md-lessons-learned.md) (project)

## Conflicts

- **Personal × official practice:** the post is by an Oracle PM, but it is a personal account; the official docs only guarantee import and size.
- **Overlap:** 005 (handoff) keeps task state; 013 (auto memory) takes notes on its own. The new part is the separate lessons file and the rule to promote a lesson to a rule or hook.

## Open items

Use it on a real conversion and see whether the file grows with useful lessons or noise.
