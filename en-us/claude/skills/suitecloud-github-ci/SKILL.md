---
name: suitecloud-github-ci
description: >
  Guide and GitHub Actions template for an SDF project: Jest, ESLint,
  project:validate --json and deploy --dryrun against a sandbox, with
  official M2M auth.
when_to_use: >
  When the user wants CI/CD for SuiteCloud, asks about SUITECLOUD_CI or
  credentials_ci.p12, or about validating in a pipeline.
argument-hint: ""
metadata:
  destination: user
  source: "033"
  url: "https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_94164947835.html"
  accessed: "2026-12-11"
  mirror-of: ci-suitecloud-github
---

# suitecloud-github-ci

A guide to build CI for an SDF project in GitHub Actions: Jest + ESLint + `project:validate --json` + `project:deploy --dryrun`, **always against a sandbox**. Template in [`workflow-template.yml`](workflow-template.yml).

## Machine-to-machine authentication (Oracle)

Per the [official page](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_94164947835.html):
1. Generate a strong passkey (32–100 alphanumeric characters) and set `SUITECLOUD_CI_PASSKEY` locally.
2. **A person** runs `suitecloud account:setup:ci` locally; the CLI creates `~/.suitecloud-sdk/credentials_ci.p12`, encrypted with the passkey. Save the auth ID.
3. In CI: put the `.p12` in the runner user's home, set `SUITECLOUD_CI=1` and the same `SUITECLOUD_CI_PASSKEY`.
4. `project.json` with `"defaultAuthId"` equal to the auth ID (the CLI doesn't change it in a pipeline).

## CLI 4.0 (release notes)

- `project:validate` now validates **on the server** (local validation was removed): it needs account credentials.
- Requires Node 24 LTS; `--json` output.

## Care

- Secrets (`SUITECLOUD_CI_PASSKEY`, base64 `.p12`) only as repository secrets; sandbox only.
- The `block-suitecloud-deploy` hook (source 024) stops Claude from running `account:setup:ci`; that is on purpose.
- A green pipeline is not a functional test.
