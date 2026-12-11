# Source 046 — /goal: a completion condition that keeps Claude working

- **URL:** https://code.claude.com/docs/en/goal
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (/goal)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/046-anthropic-goal.md`](../../fontes/046-anthropic-goal.md)

## Summary

`/goal` sets a completion condition; after each turn, an evaluator model checks whether it holds and, if not, Claude starts another turn on its own. The evaluator only judges what showed up in the conversation; it doesn't run commands. It applies to the session only; a `Stop` hook does the same in every session in its scope.

## What was read

- [/goal](https://code.claude.com/docs/en/goal): usage, `/goal clear`, evaluator, errors that clear or pause the goal, `claude -p "/goal …"`, comparison with `/loop` and a `Stop` hook.

## Actionable insights

### Insight 1 — /goal: a completion condition that keeps Claude working

- **Action:** write the condition as something Claude's output demonstrates, with a stop clause
- **When it matters:** a migration or long task with a verifiable end
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Goal › How evaluation works
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/use-goal/SKILL.md`](../claude/skills/use-goal/SKILL.md) (user)

## Conflicts

- **/goal × Stop hook:** `/goal` is a session shortcut; a `Stop` hook lives in settings and applies to every session in scope. For a permanent rule, use a hook.
- **Evaluator × truth:** the evaluator reads the conversation; if Claude doesn't show the test output, the condition isn't proven. Ask it to paste the output.
- **Quota:** each extra turn uses quota.

## Open items

Test a `/goal` on a conversion with Jest tests (source 031).
