# Source 011 — Deterministic hooks (what cannot fail)

- **URL:** https://code.claude.com/docs/en/best-practices
- **Accessed:** 2026-12-02 14:17 (America/Sao_Paulo)
- **Author / site:** Official Claude Code docs (Anthropic). Best practices section “Enforce the rules that can't have exceptions”, plus the guide [Automate actions with hooks](https://code.claude.com/docs/en/hooks-guide). No individual author.
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/011-oficial-hooks-deterministicos.md`](../../fontes/011-oficial-hooks-deterministicos.md)

## Summary

The official docs separate non-deterministic instructions (prompt, `CLAUDE.md`, skill: the model decides) from deterministic ones (hook, deny rule, managed setting: the harness always applies them). What must happen every time becomes a hook. For real enforcement use a `command`, `http` or `mcp_tool` hook (`prompt` and `agent` let a model decide) and, if the action should also stop when the hook crashes or times out, `onFailure: "block"`. A `PreToolUse` that exits with code 2 blocks the tool and sends stderr to Claude; a hook's `deny` holds in every permission mode, including `bypassPermissions`. This source extends 004 (which only said “`CLAUDE.md` is not enforcement”) with installable hooks.

## What was read

- [Best practices](https://code.claude.com/docs/en/best-practices), “Deterministic and non-deterministic instructions” and “Enforce the rules that can't have exceptions”.
- [Automate actions with hooks](https://code.claude.com/docs/en/hooks-guide): “Auto-format code after edits” and “Block edits to protected files”, events, hook location, limitations and “Hooks and permission modes”.

## Actionable insights

### Insight 1 — Block edits to protected files with `PreToolUse`

- **Action:** install `protect-files.sh` in `.claude/hooks/`, `chmod +x`, and merge `protect-files-block.json` into `.claude/settings.json`. The script reads JSON from stdin, takes `tool_input.file_path` (with `jq`) and exits 2 if it matches `.env`, `package-lock.json` or `.git/`. Official limit: Claude can still change those files through the shell; for that, an `Edit` rule in `permissions.deny` and the sandbox (source 012).
- **When it matters:** a file Claude must never edit.
- **Artifact type:** hook (script + settings block)
- **Install destination:** project
- **Source section:** “Block edits to protected files”
- **Checked against official docs:** yes

### Insight 2 — Run the formatter after edits with `PostToolUse`

- **Action:** merge `prettier-format-block.json` (official example, Prettier via `npx`, `jq`). It runs after every `Edit`/`Write`; Claude does not have to remember. `PostToolUse` cannot undo the action (the tool already ran).
- **When it matters:** an “always format” rule with no exceptions.
- **Artifact type:** hook (settings block)
- **Install destination:** project (or user, in `~/.claude/settings.json`)
- **Source section:** “Auto-format code after edits”; “Enforce steps with hooks”
- **Checked against official docs:** yes

## Artifacts produced

- `en-us/claude/hooks/protect-files.sh` — destination: `project` (`.claude/hooks/`).
- `en-us/claude/hooks/protect-files-block.json` — destination: `project` (merge into `.claude/settings.json`).
- `en-us/claude/hooks/prettier-format-block.json` — destination: `project` (or `user`), optional.
- US English mirrors of `claude/hooks/proteger-arquivos.sh`, `bloco-proteger-arquivos.json`, `bloco-formatar-prettier.json`.

## Conflicts between sources

- **Source 004 versus source 011.** No contradiction: 004 says `CLAUDE.md` is guidance, not a guarantee; 011 provides the deterministic mechanism. The docs also ask to keep the enforced set small (a hook is for a rule with zero exceptions; “prefer named exports” stays in `CLAUDE.md`).
- **Source 011 and source 012.** Hook and deny rule complement each other: deny holds in every mode; the hook covers a pattern the rule does not match. Neither stops a script that opens the file; for that, the sandbox.

## Open items

- **Not yet tested in Claude Code.** To close it: install the hook in a test project, `/hooks` should list `PreToolUse`; ask Claude to add a comment to `.env` and see the block with the `Blocked:` message; with the Prettier block, ask for a badly indented line in a JS file and see it reformatted.
