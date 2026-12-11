# Status line

**Install destination:** `user` (script in `~/.claude/`, `statusLine` key merged into `~/.claude/settings.json`). Requires `jq`. Source 048: [Status line](https://code.claude.com/docs/en/statusline).

- [`status-line.sh`](status-line.sh) — shows `[model] ctx N% | $cost | branch`. The cost comes from `cost.total_cost_usd`, **an estimate at list price**; it may differ from your bill.

Block to merge into `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "~/.claude/status-line.sh"
  }
}
```

`/statusline` also helps set it up. `refreshInterval` (optional, minimum 1) reruns the command every N seconds.
