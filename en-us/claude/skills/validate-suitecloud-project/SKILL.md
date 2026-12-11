---
name: validate-suitecloud-project
description: >
  Runs suitecloud project:validate --json against the sandbox and summarizes
  errors. On demand only: in CLI 4.0 validation uses the account.
when_to_use: >
  Only when the user types /validate-suitecloud-project.
argument-hint: ""
disable-model-invocation: true
metadata:
  destination: user
  source: "034"
  url: "https://code.claude.com/docs/en/skills"
  accessed: "2026-12-11"
  mirror-of: validar-projeto-suitecloud
---

# validate-suitecloud-project

Runs only when you call `/validate-suitecloud-project` (the skill has `disable-model-invocation: true`). In SuiteCloud CLI 4.0, `project:validate` validates **on the server** ([release notes](https://github.com/oracle/netsuite-suitecloud-sdk/releases)): every run uses an account credential. So it is not an automatic hook.

## Before

- A person already set up the **sandbox** auth ID (the `block-suitecloud-deploy` hook, source 024, stops Claude from running `account:setup`).
- `project.json` points to that auth ID (`defaultAuthId`).

## Steps

1. Confirm with the user which auth ID and that it is a sandbox. If in doubt, stop.
2. Run `suitecloud project:validate --json` at the SDF project root (add `--server` only if your CLI version asks for it; check `suitecloud project:validate --help`).
3. Summarize the JSON: errors by file and line, warnings separately. Don't fix anything unless asked.
4. If the command asks for login or license acceptance, stop and hand it back to the person.

Never run `project:deploy` without `--dryrun` from this skill.
