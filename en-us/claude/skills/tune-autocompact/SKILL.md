---
name: tune-autocompact
description: >
  Guide to the auto-compact window: /autocompact, autoCompactWindow,
  --autocompact, the environment variable and subagent autoCompactWindow,
  with the effect on cost and attention.
when_to_use: >
  When the session compacts too early or too late, or the user asks about
  /autocompact.
argument-hint: ""
metadata:
  destination: user
  source: "062"
  url: "https://code.claude.com/docs/en/model-config"
  accessed: "2026-12-11"
  mirror-of: ajustar-autocompact
---

# tune-autocompact

Sources: [Model config](https://code.claude.com/docs/en/model-config), [commands](https://code.claude.com/docs/en/commands), [sub-agents](https://code.claude.com/docs/en/sub-agents).

| Where | Applies to | Example |
| --- | --- | --- |
| `/autocompact` | current model, this and later sessions (saved in `modelSettings`) | `/autocompact 500k`, `/autocompact auto` |
| `autoCompactWindow` in settings | all models | `"autoCompactWindow": 200000` |
| `--autocompact` | one launch | `claude --autocompact 500k` |
| `CLAUDE_CODE_AUTO_COMPACT_WINDOW` | scripts and cloud; beats the others | `200000` |
| subagent frontmatter | one subagent (v2.1.296+) | `autoCompactWindow: 150000` |

Formats: a number (`200000`), a suffix (`500k`, `1M`) or 100–1000 meaning thousands. Minimum 100K; capped at the model's window. A value saved by `/autocompact` beats `autoCompactWindow` in the same scope.

Larger window = more detail, more cost per turn and less attention to long rules. Test it.
