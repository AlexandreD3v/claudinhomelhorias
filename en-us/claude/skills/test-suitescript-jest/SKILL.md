---
name: test-suitescript-jest
description: >
  Sets up offline Jest tests for SuiteScript 2.x with
  @oracle/suitecloud-unit-testing and requires green output before calling a
  conversion done.
when_to_use: >
  When converting or changing a 2.x script, or when the user asks for
  SuiteScript unit tests.
argument-hint: ""
metadata:
  destination: user
  source: "031"
  url: "https://github.com/oracle/netsuite-suitecloud-sdk/tree/master/packages/unit-testing"
  accessed: "2026-12-11"
  mirror-of: testar-suitescript-jest
---

# test-suitescript-jest

Sets up offline Jest tests for SuiteScript 2.x with Oracle's official [`@oracle/suitecloud-unit-testing`](https://github.com/oracle/netsuite-suitecloud-sdk/tree/master/packages/unit-testing) package (UPL-1.0). Oracle's code is not copied here; follow its README.

## Steps

1. Check the Node version: the unit-testing README asks for **Node 22 LTS**; SuiteCloud CLI 4.x asks for **Node 24 LTS**. If the project uses the CLI, use 24 and run the tests to confirm.
2. `npm install --save-dev @oracle/suitecloud-unit-testing jest` (devDependency).
3. Set up `jest.config.js` per the README (the package's preset/stubs) and keep tests out of the published `src/`.
4. For each converted script, write entry point tests with the `N/` module stubs (mock `record`, `search`, `log`).
5. Run `npx jest` and only say "done" with the green output pasted in the reply.

## Limits

- A stub is not the platform: governance, permissions and real data only show up in the sandbox.
- Covers 2.x only; 1.0 files have no stubs.
- There are extra community stubs (`suitecloud-unit-testing-stubs`, ISC); evaluate before using.
