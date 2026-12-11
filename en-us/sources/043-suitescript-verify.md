# Source 043 — suitescript-verify: sandbox probes to verify behavior (experimental, guide only)

- **URL:** https://github.com/nemchik/suitescript-verify
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** nemchik/suitescript-verify (comunitário, MIT, autor único)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/043-suitescript-verify.md`](../../fontes/043-suitescript-verify.md)

## Summary

A community CLI that runs probes only in a sandbox, with human approval for each write and scrubbed output, so the agent verifies what a module does instead of guessing. Published days ago, single author, not audited: it becomes only an on-demand guide skill.

## What was read

- [README and guide/agents.md](https://github.com/nemchik/suitescript-verify): sandbox only, write approval, scrubbed output, setup with certificate/role/runner, does not accept Oracle's license.

## Actionable insights

### Insight 1 — verify instead of guessing

- **Action:** evaluate carefully in a disposable sandbox
- **When it matters:** a behavior question the docs don't settle
- **Artifact type:** skill (guide, on demand)
- **Install destination:** user
- **Source section:** package README
- **Checked against official docs:** no official docs; community package

## Artifacts produced

- [`en-us/claude/skills/verify-in-sandbox/SKILL.md`](../claude/skills/verify-in-sandbox/SKILL.md) (user; experimental, installs nothing)

## Conflicts

- **Useful × mature:** the idea is good (proof over guessing), but the package is from Dec 9, 2026, single author, not audited. So it stays a guide.
- **Account setup:** it needs a deployed runner; that is a person's job, not Claude's.

## Open items

Read the package code and evaluate it in a disposable sandbox.
