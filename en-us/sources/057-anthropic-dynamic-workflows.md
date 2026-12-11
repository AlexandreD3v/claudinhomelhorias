# Source 057 — Dynamic workflows: many subagents driven by a rerunnable script

- **URL:** https://code.claude.com/docs/en/workflows
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (Dynamic workflows)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/057-anthropic-dynamic-workflows.md`](../../fontes/057-anthropic-dynamic-workflows.md)

## Summary

A workflow is a script that orchestrates many background agents, with verifier agents checking the conclusions; the report marks as "unverified" what could not be checked. It can be saved as a command. Available on all paid plans; on Pro, turn it on in `/config`. It is costly: there is a large-workflow warning.

## What was read

- [Dynamic workflows](https://code.claude.com/docs/en/workflows): availability, plan approval, `/workflows`, keys (pause, save), verifiers, report with unverified items.

## Actionable insights

### Insight 1 — Dynamic workflows: many subagents driven by a rerunnable script

- **Action:** use for large batches, with a budget and plan approval
- **When it matters:** a batch audit or conversion of many files
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Dynamic workflows
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/skills/use-dynamic-workflows/SKILL.md`](../claude/skills/use-dynamic-workflows/SKILL.md) (user)

## Conflicts

- **Batch × cost:** many agents multiply usage; set a budget and pilot on a subset.
- **Workflow × /batch × agent teams:** a workflow follows a script; `/batch` (source 058) splits into units with worktrees; pick by task type.

## Open items

Pilot a workflow on a small audit and measure the cost.
