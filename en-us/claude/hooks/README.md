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

## Source 019 hooks

**Install destination:** `project` (scripts in `.claude/hooks/`, blocks merged into `.claude/settings.json`). Requires `jq`.

- [`block-large-read.sh`](block-large-read.sh) + [`block-large-read-block.json`](block-large-read-block.json) — `PreToolUse` on `Read`; exits 2 if the read is of the whole file and it has more than 350 lines (or `OFFLOAD_IO_MIN_LINES` / `DESVIAR_IO_MIN_LINHAS`). Allows `offset`/`limit`, small files and the `cheap-reader`, `leitor-barato`, `boilerplate-writer` and `gerador-boilerplate` subagents (`agent_type`). The block sets `onFailure: "block"`.
- [`block-bash-large-read.sh`](block-bash-large-read.sh) + [`block-bash-large-read-block.json`](block-bash-large-read-block.json) — `PreToolUse` on `Bash`; exits 2 for `cat`/`less`/`more` (and `tail -n +1`) on a large file. Allows `head`, `head -N`, `tail -n 20`, pipes and stdout redirection. The block sets `onFailure: "block"`.

Install them together with the [`offload-heavy-io`](../skills/offload-heavy-io/SKILL.md) skill and the subagents. Without the subagent, the hook only blocks and has nowhere to offload to. Merge with the source 011 hooks; do not replace `settings.json`.

## Source 022 hooks

**Install destination:** `project` (script in `.claude/hooks/`, block merged into `.claude/settings.json`). Requires `jq`.

- [`block-nlapi-in-21.sh`](block-nlapi-in-21.sh) + [`block-nlapi-in-21-block.json`](block-nlapi-in-21-block.json) (`bloquear-nlapi-em-21`) — `PreToolUse` on `Write|Edit`, `.js`/`.ts` only; exits 2 if the resulting file declares `@NApiVersion 2.1` and still has `nlapi*`/`nlobj*` (a 2.1 script cannot call 1.0 APIs). Lets a 1.0 file without a 2.1 annotation, a clean 2.1 file and other file types through. For `Edit`, the result is approximated (file without `old_string` + `new_string`). A comment with `nlapi…` in a 2.1 file also blocks. The block carries `onFailure: "block"`.

When converting, switch the annotation to 2.1 last. Pairs with the [`suitescript-21-rules.md`](../rules/suitescript-21-rules.md) rule and the [`convert-suitescript-21`](../skills/convert-suitescript-21/SKILL.md) and [`use-suitecloud-plugin`](../skills/use-suitecloud-plugin/SKILL.md) skills. Merge with the source 011 and 019 hooks; do not replace `settings.json`.

## Source 024 hooks

**Install destination:** `project` (script in `.claude/hooks/`, block merged into `.claude/settings.json`). Requires `jq`.

- [`block-suitecloud-deploy.sh`](block-suitecloud-deploy.sh) + [`block-suitecloud-deploy-block.json`](block-suitecloud-deploy-block.json) — `PreToolUse` on `Bash`; exits 2 on `project:deploy` without `--dryrun`, `file:upload` and `account:setup`. The block has `deny` for upload and setup (not deploy, since deny would also block `--dryrun`). Text matching only: `sh -c` or a script the agent writes slip through.

## Source 029 hooks

**Install destination:** `project` (script in `.claude/hooks/`, block merged into `.claude/settings.json`). Requires `jq`.

- [`run-suitescript-eslint.sh`](run-suitescript-eslint.sh) + [`run-suitescript-eslint-block.json`](run-suitescript-eslint-block.json) — `PostToolUse` on `Write|Edit`, `.js`/`.ts` only; runs the project's `node_modules/.bin/eslint` and exits 2 if lint fails (the write already happened; Claude fixes it). Without ESLint installed, it does nothing. Suggested plugin: `eslint-plugin-suitescript` (community).

## Source 032 hooks

**Install destination:** `project` (script in `.claude/hooks/`, block merged into `.claude/settings.json`). Requires `jq`.

- [`protect-compiled-js.sh`](protect-compiled-js.sh) + [`protect-compiled-js-block.json`](protect-compiled-js-block.json) — `PreToolUse` on `Write|Edit`; with `tsconfig.json` at the root, exits 2 on `.js` under `FileCabinet/SuiteScripts/` (compiler output). Folder adjustable via `COMPILED_DIR`.

## Source 036 hooks

**Install destination:** `project` (script in `.claude/hooks/`, block merged into `.claude/settings.json`). Requires `jq`.

- [`reinject-handoff.sh`](reinject-handoff.sh) + [`precompact-instructions.sh`](precompact-instructions.sh) + [`session-memory-block.json`](session-memory-block.json) — `SessionStart` (`resume|compact`) returns the start of `HANDOFF.md` as `additionalContext` (cut at 9,000 characters; the docs cap it at 10,000); `PreCompact` prints the summary instructions. They don't block.

## Source 038 hooks

**Install destination:** `project` (script in `.claude/hooks/`, block merged into `.claude/settings.json`). Requires `jq`.

- [`log-loaded-instructions.sh`](log-loaded-instructions.sh) + [`log-loaded-instructions-block.json`](log-loaded-instructions-block.json) — `InstructionsLoaded`; writes time, `load_reason`, `memory_type`, file and trigger to `.claude/loaded-instructions.log`. Observe only (the event ignores the exit code).
