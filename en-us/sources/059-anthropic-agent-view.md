# Source 059 — Agent view: one dashboard for background sessions

- **URL:** https://code.claude.com/docs/en/agent-view
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (Agent view)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/059-anthropic-agent-view.md`](../../fontes/059-anthropic-agent-view.md)

## Summary

`claude agents` opens a screen with all background sessions: running, waiting for you, done. `/bg` (or `/background`) sends the current session there; `←` on an empty prompt does the same and opens the dashboard; `/fork` copies the conversation into a new background session while you keep going. It is a research preview. I did not read the version or plan requirements. **Partial read** of the source.

## What was read

- [Agent view](https://code.claude.com/docs/en/agent-view): `claude agents`, attach with `Enter`/`→`, detach with `←`, `/bg`, `/fork`, research preview, shortcuts with minimum versions.

## Actionable insights

### Insight 1 — Agent view: one dashboard for background sessions

- **Action:** use it to follow several sessions without scrolling transcripts
- **When it matters:** more than one long task at once
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** Agent view
- **Checked against official docs:** partial: version/plan requirements not read

## Artifacts produced

- [`en-us/claude/skills/use-agent-view/SKILL.md`](../claude/skills/use-agent-view/SKILL.md) (user)

## Conflicts

- **Parallel × quota:** several sessions in parallel multiply usage.
- **Research preview:** interface and shortcuts may change.
- **`/fork` without agent view:** with agent view off, `/fork` becomes a forked subagent, not a session.

## Open items

Read the agent view version and plan requirements before recommending it.
