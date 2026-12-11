---
name: use-hookify
description: >
  Guide to the official hookify plugin: create Markdown regex rules that
  warn about or block commands, edits, prompts or stopping.
when_to_use: >
  When the user repeats the same correction, wants to turn an instruction
  into a hook without writing a script, or asks about hookify.
argument-hint: ""
metadata:
  destination: user
  source: "051"
  url: "https://github.com/anthropics/claude-plugins-official/tree/main/plugins/hookify"
  accessed: "2026-12-11"
  mirror-of: usar-hookify
---

# use-hookify

Source: [hookify](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/hookify).

## Install and use

`/plugin install hookify@claude-plugins-official`, then:

- `/hookify <behavior to avoid>` creates `.claude/hookify.<name>.local.md`;
- `/hookify` with no argument analyzes the conversation and proposes rules;
- `/hookify:list`, `/hookify:configure` (turn on and off), `/hookify:help`.

## Rule format

```markdown
---
name: block-rm-rf
enabled: true
event: bash
pattern: rm\s+-rf
action: block
---
Dangerous command. Check the path.
```

Events: `bash`, `file` (Edit, Write, MultiEdit), `stop`, `prompt`, `all`. Action: `warn` (default) or `block`.

## When to prefer a script

A rule that depends on file content (e.g. `@NApiVersion 2.1` + `nlapi`) is better as a `jq` script (source 022).
