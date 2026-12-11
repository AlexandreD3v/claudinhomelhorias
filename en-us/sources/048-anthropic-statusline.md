# Source 048 — Status line with model, context %, estimated cost and branch

- **URL:** https://code.claude.com/docs/en/statusline
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial do Claude Code (Status line)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/048-anthropic-statusline.md`](../../fontes/048-anthropic-statusline.md)

## Summary

The status line runs a command that gets the session JSON on stdin and prints one line. With `context_window.used_percentage` and `cost.total_cost_usd`, you see context and cost without typing `/context`. The docs warn the cost is an estimate at list price.

## What was read

- [Status line](https://code.claude.com/docs/en/statusline): `statusLine` key (`type: command`), JSON fields, `refreshInterval`, `/statusline`, estimated cost.

## Actionable insights

### Insight 1 — see context and cost at all times

- **Action:** install the script and merge `statusLine`
- **When it matters:** long sessions (sources 004 and 008)
- **Artifact type:** status line script + settings block
- **Install destination:** user
- **Source section:** Status line
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/statusline/status-line.sh`](../claude/statusline/status-line.sh) (user; tested with simulated JSON)

## Conflicts

- **Estimated cost × bill:** the value is an estimate at list price and may differ from what you're charged (official docs).

## Open items

Use it in a real session and compare values with `/context` and `/usage`.
