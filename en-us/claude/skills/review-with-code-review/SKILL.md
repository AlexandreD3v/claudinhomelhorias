---
name: review-with-code-review
description: >
  Guide to local /code-review, REVIEW.md (review-only rules, read from
  origin's default branch) and /eval-builder to measure which past bugs the
  review catches.
when_to_use: >
  Before opening a PR, when the user wants a local bug review, or asks about
  REVIEW.md and /eval-builder.
argument-hint: ""
metadata:
  destination: user
  source: "053"
  url: "https://code.claude.com/docs/en/code-review-local"
  accessed: "2026-12-11"
  mirror-of: revisar-com-code-review
---

# review-with-code-review

Sources: [/code-review](https://code.claude.com/docs/en/code-review-local) and [/eval-builder](https://code.claude.com/docs/en/eval-builder).

## /code-review

`/code-review` (or `/review`) reviews the current branch and uncommitted changes for correctness bugs and reports in the conversation; you can ask it to apply the fixes. It also takes a PR or path as target.

## REVIEW.md

- Review-only rules, at the root. Template: [`review-template.md`](review-template.md).
- The review follows the `REVIEW.md` on **`origin`'s default branch**, as of the last fetch. Requires v2.1.333+.
- Changed the file? Merge into the default branch and `git fetch`.

## /eval-builder

Builds an eval that runs `/code-review` on old PRs from history and shows which past bugs it would catch. Use the result to tune `REVIEW.md`.
