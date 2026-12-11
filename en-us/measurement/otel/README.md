# Local OTel (source 066, M8)

**Install destination:** `user` for the settings ([`claude/settings/local-telemetry.example.json`](../../claude/settings/local-telemetry.example.json), merged into `~/.claude/settings.json`) and `repo` for the Collector (this folder, run on your machine). **Inactive by default:** `CLAUDE_CODE_ENABLE_TELEMETRY` ships as `"0"` (the docs only document `1` to turn it on; for certainty, just don't merge the file). Status: parcial, not tested. pt-BR original: [`medicao/otel/`](../../../medicao/otel/README.md).

## Why user settings

The environment variables page says project and local settings **can't** set the OpenTelemetry exporter variables. So the block goes into `~/.claude/settings.json` (or your shell, with `export`).

## What gets recorded

- `OTEL_LOG_TOOL_DETAILS=1`: skill, tool and Bash command names in events (without it, your own skills show as `custom_skill`). **Bash commands may contain data**; turn it off if the project puts secrets on the command line.
- `OTEL_LOG_USER_PROMPTS` **is left out on purpose**: the default is off, and the text of your prompts isn't recorded.
- `OTEL_LOG_ASSISTANT_RESPONSES="0"`: keeps responses redacted (documented value).
- Nothing goes to third parties: the Collector listens only on `127.0.0.1` and writes to `./data/`.

## Turn on

```bash
cd "$REPO/en-us/measurement/otel" && mkdir -p data && docker compose up -d
# in the merged ~/.claude/settings.json: "CLAUDE_CODE_ENABLE_TELEMETRY": "1"
```

To verify, the docs say to look for the `claude_code.session.count` metric, emitted when a session starts: `grep -c session.count data/metrics.jsonl`. If nothing arrives, run `claude --debug-file /tmp/claude-debug.log` and look for `[3P telemetry]` errors.

## Read

`data/events.jsonl` holds the events (`claude_code.compaction`, `claude_code.hook_execution_complete` with `num_blocking`, `claude_code.skill_activated`, `claude_code.tool_result`…). The report (M4) reads that file with `--otel`. For a dashboard, the community has Grafana dashboard 25255 (Prometheus); not tested.

## Turn off

`"CLAUDE_CODE_ENABLE_TELEMETRY": "0"` (or remove the block) and `docker compose down`.
