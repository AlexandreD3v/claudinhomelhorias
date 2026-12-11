---
name: setup-large-repo
description: >
  Guide to set up a large repository or monorepo: claudeMdExcludes, Read
  deny for generated and vendored code, worktree.sparsePaths and code
  intelligence.
when_to_use: >
  When the repository is large or a monorepo, Claude reads irrelevant
  packages or generated code, or worktrees get heavy.
argument-hint: ""
metadata:
  destination: user
  source: "049"
  url: "https://code.claude.com/docs/en/large-codebases"
  accessed: "2026-12-11"
  mirror-of: configurar-repo-grande
---

# setup-large-repo

Source: [Large codebases](https://code.claude.com/docs/en/large-codebases).

| Problem | Setting |
| --- | --- |
| CLAUDE.md and rules from packages you don't work in | `claudeMdExcludes` (any scope; arrays merge) |
| Claude opens build, generated or vendored files | `Read` in `permissions.deny` |
| Worktree with the whole repository | `worktree.sparsePaths` |
| Scans files to find a definition | code intelligence plugin (source 065) |

```json
{
  "claudeMdExcludes": ["**/packages/web/**"],
  "permissions": { "deny": ["Read(./**/dist/**/*)", "Read(./**/build/**/*)", "Read(./**/*.generated.*)", "Read(./**/vendor/**/*)"] },
  "worktree": { "sparsePaths": [".claude", "packages/api", "packages/shared"] }
}
```

- A relative path in `Read(...)` anchors at the directory where the session started; if you start in subfolders, use `//` absolute paths.
- `sparsePaths` applies to every worktree in the session: list everything any subagent needs.
- Per-directory CLAUDE.md loads on demand; per-package skills keep the rest out of context.

Merge into the right settings (project or local); don't replace the file.
