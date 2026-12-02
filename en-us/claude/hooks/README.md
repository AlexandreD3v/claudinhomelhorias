# Hooks

**Install destination for the examples in this folder:** `project` (script in `.claude/hooks/` and block merged into `.claude/settings.json`). The value is also in the header of [`example.sh`](example.sh). The JSON in [`example-block.json`](example-block.json) carries no unofficial key, so it can be merged.

Claude Code does **not** load this folder on its own. Hooks are declared in the `hooks` object of a settings file (`.claude/settings.json`, `.claude/settings.local.json` or `~/.claude/settings.json`). The scripts here are the `command` that config points to.

**Official guide:** [Automate actions with hooks](https://code.claude.com/docs/en/hooks-guide) and the [reference](https://code.claude.com/docs/en/hooks). In the session, check with `/hooks`.

**Install:**

1. Copy the script into the project (by convention, `.claude/hooks/`) and make it executable on macOS/Linux (`chmod +x`).
2. Merge the matching JSON block into the target `settings.json`. Do not replace the whole file if it already has other hooks.
3. For rules that must not fail together with the hook, the official reference describes `onFailure: "block"` on the handler.

Typical format (event → list of matchers → handlers):

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [
          {
            "type": "command",
            "command": "./.claude/hooks/example.sh"
          }
        ]
      }
    ]
  }
}
```

An empty matcher (`""`) matches every event of that type. The script receives JSON on stdin (fields such as `tool_input`). Exit `0` lets it proceed; exit `2` usually blocks and sends stderr back to Claude.

Files in this package: [`example.sh`](example.sh) and the block in [`example-block.json`](example-block.json). They are teaching examples — install only if you want a starting point.

## Source 011 hooks

**Install destination:** `project` (script in `.claude/hooks/`, block merged into `.claude/settings.json`). Requires `jq`.

- [`protect-files.sh`](protect-files.sh) + [`protect-files-block.json`](protect-files-block.json) — `PreToolUse` on `Edit|Write`; exits 2 for `.env`, `package-lock.json` and `.git/` (official “Block edits to protected files” example). Does not cover the shell: combine with `permissions.deny` and the sandbox (source 012).
- [`prettier-format-block.json`](prettier-format-block.json) — `PostToolUse` on `Edit|Write` that runs Prettier (official example). Optional; also works at `user` level (`~/.claude/settings.json`).

For real enforcement the official docs ask for a `command`, `http` or `mcp_tool` hook and `onFailure: "block"` if the action should stop when the hook fails. Detail: [`sources/011-official-deterministic-hooks.md`](../../sources/011-official-deterministic-hooks.md).
