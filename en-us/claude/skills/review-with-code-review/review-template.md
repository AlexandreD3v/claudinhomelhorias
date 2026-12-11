<!--
Install destination: project (./REVIEW.md at the root, committed on origin's default branch)
Fonte: 053 — https://code.claude.com/docs/en/code-review-local — accessed 2026-12-11 (America/Sao_Paulo). Not tested.
Requires Claude Code v2.1.333+; /code-review reads REVIEW.md from origin's default branch as of the last fetch.
-->

# Review rules

- Correctness before style: flag logic bugs, edge cases and silent errors first.
- SuiteScript: a file with `@NApiVersion 2.1` must not have `nlapi*`/`nlobj*`; `record.load` + `save` in a loop is a governance bug.
- Every behavior change needs a test or a sandbox test step described in the PR.
- Don't comment on formatting the linter already covers.
