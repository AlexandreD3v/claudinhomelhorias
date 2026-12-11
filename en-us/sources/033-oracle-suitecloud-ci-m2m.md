# Source 033 — GitHub Actions CI for SuiteCloud with machine-to-machine authentication

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_94164947835.html
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Oracle NetSuite Help Center (M2M) + release notes do SuiteCloud SDK + Mokuhub (comunitário)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/033-oracle-ci-suitecloud-m2m.md`](../../fontes/033-oracle-ci-suitecloud-m2m.md)

## Summary

Oracle documents M2M authentication for CI (`SUITECLOUD_CI`, `SUITECLOUD_CI_PASSKEY`, `credentials_ci.p12`, `defaultAuthId`). CLI 4.0 moved validation to the server. The skill explains the flow and ships a workflow template with Jest, ESLint, validate and deploy `--dryrun`, sandbox only.

## What was read

- [M2M for CI/CD](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_94164947835.html): variables, local `account:setup:ci`, `.p12` in home, `defaultAuthId`.
- [Release notes](https://github.com/oracle/netsuite-suitecloud-sdk/releases): 4.0.0 removes local validation, Node 24, `--json`.
- [Mokuhub](https://mokuhub.com/blog/suitecloud-cli-4-validation-ci-cd) (community): pipeline example.

## Actionable insights

### Insight 1 — CI with automatic proof

- **Action:** copy the template into `.github/workflows/` and set the sandbox secrets
- **When it matters:** SDF repository with PRs
- **Artifact type:** skill + workflow template
- **Install destination:** user (skill); project (workflow)
- **Source section:** Oracle M2M; 4.0.0 release notes
- **Checked against official docs:** yes; the template itself was not run

## Artifacts produced

- [`en-us/claude/skills/suitecloud-github-ci/SKILL.md`](../claude/skills/suitecloud-github-ci/SKILL.md) + [`workflow-template.yml`](../claude/skills/suitecloud-github-ci/workflow-template.yml) (user; the workflow goes in the project)

## Conflicts

- **`.p12` folder:** the Oracle page writes `~/.suitecloud-sdk/` in the local step and `~/.suitecoud-sdk/` (no "l") in the CI step. It looks like a typo; the template uses `~/.suitecloud-sdk/`. Confirm on the runner.
- **Local × server validation:** older guides run `project:validate` offline; in CLI 4.0 it uses the account.
- **Node 22 × 24:** see source 031.

## Open items

Run the workflow in a test repository with a sandbox; check the `.p12` folder and whether CI must accept the license.
