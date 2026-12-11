# Rules (`.claude/rules/`)

Markdown files whose only frontmatter key read by Claude Code is `paths`. Without `paths`, the rule behaves like a general instruction; with `paths`, it only enters the context when the files being worked on match the globs.

**Install:** copy the `.md` into `.claude/rules/` (project) or `~/.claude/rules/` (user).

**Minimal valid example:**

```markdown
---
paths:
  - "**/*.ts"
  - "**/*.tsx"
---

- Use 2-space indentation in these files.
- Do not export dead symbols; delete the code instead of commenting it out in a block.
```

Docs: [How Claude remembers your project](https://code.claude.com/docs/en/memory) (`.claude/rules/` section).

Rules from external sources:

- [`suitescript-21-rules.md`](suitescript-21-rules.md) (`regras-suitescript-21.md`) — SuiteScript 2.1 conventions for the `.js`/`.ts` files under `FileCabinet/SuiteScripts/` (adjust the globs); content from source 021 (destination: `project`; source 022).
- [`suitescript-governance-rules.md`](suitescript-governance-rules.md) — governance (usage units) for files under `FileCabinet/SuiteScripts/` (destination: `project`; source 026).
- [`suitescript-query-rules.md`](suitescript-query-rules.md) — paged queries (SuiteQL, `N/query`, `runPaged`) per the official limits (destination: `project`; source 040).
