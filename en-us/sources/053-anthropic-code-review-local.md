# Source 053 — Local /code-review with REVIEW.md and /eval-builder to tune the review

- **URL:** https://code.claude.com/docs/en/code-review-local
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (code-review local, eval-builder)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/053-anthropic-code-review-local.md`](../../fontes/053-anthropic-code-review-local.md)

## Summary

`/code-review` (alias `/review`) reviews the branch's changes for correctness bugs and can apply fixes. It follows the root `REVIEW.md` from `origin`'s default branch (v2.1.333+). `/eval-builder` runs the review on old PRs to see which past bugs it would catch and helps tune `REVIEW.md`.

## What was read

- [Local code review](https://code.claude.com/docs/en/code-review-local): usage, targets, root and subdirectory `REVIEW.md`, v2.1.333+, `origin` after fetch.
- [Eval builder](https://code.claude.com/docs/en/eval-builder): eval over old PRs, tuning `REVIEW.md`.

## Actionable insights

### Insight 1 — Local /code-review with REVIEW.md and /eval-builder to tune the review

- **Action:** create a short `REVIEW.md` and measure with `/eval-builder`
- **When it matters:** before opening a conversion PR
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Local code review › REVIEW.md
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/review-with-code-review/SKILL.md`](../claude/skills/review-with-code-review/SKILL.md) (user)
- [`en-us/claude/skills/review-with-code-review/review-template.md`](../claude/skills/review-with-code-review/review-template.md) (project)

## Conflicts

- **Current × default branch:** the `REVIEW.md` read is the one on `origin`'s default branch as of the last fetch, not your branch's. Changed it? Merge and `git fetch`.
- **Complements 017/018:** model review still doesn't replace testing.

## Open items

Run `/eval-builder` on this kind of repository and see how many old bugs the review catches.
