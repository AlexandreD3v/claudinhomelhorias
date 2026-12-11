# Source 027 — SuiteScript governance reviewer subagent (read-only)

- **URL:** https://code.claude.com/docs/en/sub-agents
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial de subagentes do Claude Code + Florencia Meilán (PM da Oracle NetSuite, post no LinkedIn)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/027-subagente-revisor-governanca.md`](../../fontes/027-subagente-revisor-governanca.md)

## Summary

The subagents docs recommend one task per subagent, with restricted tools and isolated context. Florencia Meilán, an Oracle NetSuite PM, reported using reviewer subagents in her SuiteScript workflow. Here it becomes the `governance-reviewer` subagent, with only `Read, Grep, Glob`, which returns a unit-risk table without touching the code.

## What was read

- [Subagents](https://code.claude.com/docs/en/sub-agents): `tools`, `model` fields; isolated context; the `description` drives delegation.
- [Florencia Meilán's post](https://www.linkedin.com/posts/florencia-meil%C3%A1n-65b74512_claudecode-ai-netsuitedev-activity-7424098385919401984-Bk4E) (Feb 2, 2026; read via search, LinkedIn page): reviewer subagents and a lessons file.

## Actionable insights

### Insight 1 — reviewer separate from the author

- **Action:** delegate to `governance-reviewer` after each conversion
- **When it matters:** scripts with loops, scheduled or Map/Reduce
- **Artifact type:** subagent
- **Install destination:** user
- **Source section:** Sub-agents
- **Checked against official docs:** yes, format and fields; the practice comes from the post

## Artifacts produced

- [`en-us/claude/agents/governance-reviewer.md`](../claude/agents/governance-reviewer.md) (user)

## Conflicts

- **Model review × volume test:** Amit Kothari (source 026) shows governance only shows up with real volume. The subagent is triage; the sandbox test decides.
- **Complements 018:** review without trusting the author's self-report; here the reviewer cannot even edit.

## Open items

Test the subagent on a real conversion and adjust `model` if the review is shallow.
