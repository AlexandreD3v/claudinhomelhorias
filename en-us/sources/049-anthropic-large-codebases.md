# Source 049 — Set up Claude Code for a large repository or monorepo

- **URL:** https://code.claude.com/docs/en/large-codebases
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (Large codebases)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/049-anthropic-repositorio-grande.md`](../../fontes/049-anthropic-repositorio-grande.md)

## Summary

The large codebases docs combine four settings: `claudeMdExcludes` to skip CLAUDE.md and rules of packages you don't work in, `Read` in `permissions.deny` for generated and vendored code, `worktree.sparsePaths` for worktrees with only the needed folders, and a code intelligence plugin to find definitions without scanning files.

## What was read

- [Large codebases](https://code.claude.com/docs/en/large-codebases): settings table, `claudeMdExcludes` examples, `Read(./**/dist/**/*)` etc., `worktree.sparsePaths`, note on relative paths anchored at the session directory.

## Actionable insights

### Insight 1 — Set up Claude Code for a large repository or monorepo

- **Action:** apply only the settings the repository needs
- **When it matters:** a monorepo or a codebase with lots of generated code
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Large codebases
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/setup-large-repo/SKILL.md`](../claude/skills/setup-large-repo/SKILL.md) (user)

## Conflicts

- **Complements 004 and 019:** 004 slims context and 019 blocks large reads; this is static repository configuration.
- **Static exclusion × daily focus:** `claudeMdExcludes` is not a per-task switch; to focus on a package, start Claude there.

## Open items

Apply it to a real monorepo and compare `/context` before and after.
