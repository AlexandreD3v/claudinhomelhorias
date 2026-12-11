---
name: use-goal
description: >
  Helps write a /goal condition that Claude's output can verify, with a stop
  clause, and explains when to prefer a Stop hook.
when_to_use: >
  When the user wants Claude to keep going on its own until a criterion, or
  asks about /goal.
argument-hint: ""
metadata:
  destination: user
  source: "046"
  url: "https://code.claude.com/docs/en/goal"
  accessed: "2026-12-11"
  mirror-of: usar-goal
---

# use-goal

Source: [/goal](https://code.claude.com/docs/en/goal).

## How it works

`/goal <condition>` starts a turn right away. After each turn, a model checks the condition against **what Claude showed in the conversation**; it doesn't run commands or read files. The goal clears when the condition holds, when the evaluator judges it impossible, or on an error you have to fix. `/goal clear` removes it earlier.

## Writing the condition

1. Something Claude's output proves: "the tests in `test/auth` pass and the `npx jest` output is pasted".
2. A stop clause: "or stop after 15 turns" / "or stop if the same error appears 3 times".
3. Explicit scope: folder, module, file list.

## /goal × Stop hook

`/goal` applies only to the session. For a rule that always applies (e.g. never stop with a red test), use a `Stop` hook in settings.

## Cost

Each extra turn uses quota. In a non-interactive session: `claude -p "/goal …"`.
