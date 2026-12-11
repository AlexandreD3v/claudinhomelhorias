# Source 031 — Jest unit tests for SuiteScript 2.x with Oracle's official package

- **URL:** https://github.com/oracle/netsuite-suitecloud-sdk/tree/master/packages/unit-testing
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Oracle (netsuite-suitecloud-sdk, pacote unit-testing, UPL) + Mokuhub (comunitário)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/031-oracle-suitecloud-unit-testing.md`](../../fontes/031-oracle-suitecloud-unit-testing.md)

## Summary

Oracle's official `@oracle/suitecloud-unit-testing` package (1.9.1, UPL-1.0) ships 2.x module stubs to run Jest without a NetSuite account. That gives Claude an executable test to prove the conversion. The skill points to the README (UPL license: not copied) and records the Node version conflict.

## What was read

- [Unit-testing README](https://github.com/oracle/netsuite-suitecloud-sdk/tree/master/packages/unit-testing): `npm install --save-dev @oracle/suitecloud-unit-testing jest`, Jest, 2.x stubs, Node 22 LTS.
- [CLI release notes](https://github.com/oracle/netsuite-suitecloud-sdk/releases): 4.0.0 requires Node 24 LTS.
- [Mokuhub](https://mokuhub.com/blog/suitecloud-cli-4-validation-ci-cd) (community): offline tests in CI.

## Actionable insights

### Insight 1 — an executable test before saying done

- **Action:** set up Jest + stubs and require green output
- **When it matters:** every conversion to 2.1
- **Artifact type:** skill
- **Install destination:** user
- **Source section:** package README
- **Checked against official docs:** yes (Oracle's official README)

## Artifacts produced

- [`en-us/claude/skills/test-suitescript-jest/SKILL.md`](../claude/skills/test-suitescript-jest/SKILL.md) (user)

## Conflicts

- **Node 22 × Node 24:** the unit-testing README asks for Node 22 LTS; SuiteCloud CLI 4.0.0 asks for Node 24 LTS. Two Oracle pages disagree; if you use the CLI, prefer 24 and confirm the tests run.
- **Stub × platform:** a stub reproduces neither governance nor data; a sandbox test is still needed.

## Open items

Run the skill on a real project and confirm Jest + stubs work on Node 24.
