# Source 051 — hookify plugin: turn an unwanted behavior into a hook with one sentence

- **URL:** https://github.com/anthropics/claude-plugins-official/tree/main/plugins/hookify
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Anthropic (claude-plugins-official, plugin hookify)
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/051-anthropic-hookify.md`](../../fontes/051-anthropic-hookify.md)

## Summary

`hookify` creates Markdown rules (`.claude/hookify.<name>.local.md`) with `event`, `pattern` (regex) and `action` (`warn` or `block`), from `/hookify <behavior>` or by analyzing the conversation. It delivers the source 022 idea: if you keep repeating the instruction, make it a hook.

## What was read

- [hookify README](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/hookify): `/hookify`, `/hookify:list`, `/hookify:configure`, `/hookify:help`; events `bash`, `file`, `stop`, `prompt`, `all`; actions `warn` (default) and `block`.

## Actionable insights

### Insight 1 — hookify plugin: turn an unwanted behavior into a hook with one sentence

- **Action:** use `/hookify` when the same correction repeats
- **When it matters:** a repeated mistake a regex can catch
- **Artifact type:** skill (guide)
- **Install destination:** user
- **Source section:** README › Rule Configuration Format
- **Checked against official docs:** yes (official repository)

## Artifacts produced

- [`en-us/claude/skills/use-hookify/SKILL.md`](../claude/skills/use-hookify/SKILL.md) (user)

## Conflicts

- **hookify × jq script:** a regex rule is quick to create but doesn't replace a script that understands the JSON (like those in sources 011, 022, 024).
- **Local files:** the plugin writes `.local.md` files in the project; review what it creates.

## Open items

Create a rule for `nlapi` and compare it with the 022 hook.
