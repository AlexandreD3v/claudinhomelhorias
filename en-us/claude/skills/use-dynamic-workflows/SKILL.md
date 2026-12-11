---
name: use-dynamic-workflows
description: >
  Guide to dynamic workflows: when to use them, plan approval, following in
  /workflows, verifiers, saving as a command and cost.
when_to_use: >
  When the task is a large batch audit or migration and the user accepts the
  cost of many agents.
argument-hint: ""
metadata:
  destination: user
  source: "057"
  url: "https://code.claude.com/docs/en/workflows"
  accessed: "2026-12-11"
  mirror-of: usar-workflows-dinamicos
---

# use-dynamic-workflows

Source: [Dynamic workflows](https://code.claude.com/docs/en/workflows).

- Available on paid plans (and API, Bedrock, Agent Platform, Foundry). On Pro, turn it on in the Dynamic workflows row of `/config`.
- Claude writes the script; you approve the plan before it runs.
- Runs in the background; `/workflows` opens progress (key `p` pauses, `s` saves the script as a command).
- Verifier agents check the conclusions; what couldn't be checked shows as **unverified**.

## Before running

1. Pilot on a small subset.
2. Set a budget; large workflows warn.
3. Prefer `/batch` (source 058) when units are independent and each needs a worktree and PR.
