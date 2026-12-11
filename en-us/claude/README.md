# Installable package (`en-us/claude/`)

US English mirror of [`claude/`](../../claude/), the Claude Code package. It follows the `.claude/` layout of Claude Code, plus a starter `CLAUDE.md` to copy selectively. Claude Code does **not** read this folder on its own: copy what you need (see [`../USAGE.md`](../USAGE.md)). Material for the Claude app (chat/Desktop) lives in the sibling folder [`../claude-app/`](../claude-app/).

Skills, agents and the output style here have **English names** that differ from the pt-BR ones, so both versions can be installed side by side in `~/.claude/` without colliding. The name map is in [`../USAGE.md`](../USAGE.md#name-map).

| Subfolder | Maps to | What is there today |
| --- | --- | --- |
| [`CLAUDE.md`](CLAUDE.md) | `./CLAUDE.md`, `./.claude/CLAUDE.md` or `~/.claude/CLAUDE.md` | Short starter based on the official practices |
| [`snippets/`](snippets/) | Pieces to merge into an existing `CLAUDE.md` | `share-agents-md`, `claude-md-suitescript-conversion` (022), `claude-md-lessons-learned` (037) |
| [`skills/`](skills/) | `.claude/skills/` or `~/.claude/skills/` | `process-source`, `use-opusplan`, `use-code-mode`, `trim-context`, `write-handoff`, `delegate-and-review`, `offload-heavy-io`, `use-suitecloud-plugin`, `convert-suitescript-21`, `where-to-persist-instructions`, `review-suitescript-governance`, `check-suitescript-compat`, `test-suitescript-jest`, `suitecloud-github-ci`, `validate-suitecloud-project`, `review-pr-with-claude-action`, `modernize-with-proof`, `verify-in-sandbox`, `suitescript-21-templates`, `use-goal`, `debug-config`, `setup-large-repo`, `use-security-guidance`, `use-hookify`, `maintain-claude-md`, `review-with-code-review`, `reduce-permission-prompts`, `choose-permission-mode`, `schedule-tasks`, `use-dynamic-workflows`, `use-batch`, `use-agent-view`, `manage-sessions`, `measure-skill-cost`, `tune-autocompact`, `understand-mcp-tool-search`, `use-typescript-lsp`, `measure-improvement` |
| [`commands/`](commands/) | `.claude/commands/` (legacy format) | README with an example only; prefer skills |
| [`agents/`](agents/) | `.claude/agents/` or `~/.claude/agents/` | Subagents `source-extractor`, `cheap-reader`, `boilerplate-writer`, `governance-reviewer` (027), `suitescript-inventory-agent` (028), `conversion-reviewer-memory` (039) |
| [`hooks/`](hooks/) | Scripts referenced by `hooks` in settings | Minimal example, `protect-files` (011), `block-large-read` and `block-bash-large-read` (019), `block-nlapi-in-21` (022), `block-suitecloud-deploy` (024), `run-suitescript-eslint` (029), `protect-compiled-js` (032), `reinject-handoff`, `precompact-instructions` (036), `log-loaded-instructions` (038), `log-signals` (066/M5), `lib-log-block` (066/M7, log in hooks 011/022/024/032) |
| [`settings/`](settings/) | `.claude/settings.json` or `~/.claude/settings.json` | Examples to merge, not to copy over; `deny-netsuite-mcp-writes` (025, inactive), `local-telemetry.example.json` (066/M8, user, inactive) |
| [`rules/`](rules/) | `.claude/rules/` | README with the format; `suitescript-21-rules` (022), `suitescript-governance-rules` (026), `suitescript-query-rules` (040) |
| [`output-styles/`](output-styles/) | `.claude/output-styles/` | Styles `concise-en-us` and `ss21-conversion-report` (022) |
| [`statusline/`](statusline/) | Script referenced by `statusLine` in `~/.claude/settings.json` | `status-line` (048), `status-line-measure` (066/M6) |
| [`opcional/`](opcional/) | Nothing: Claude Code does not read this folder. Copy by hand, when you want, to `.claude/skills/` or `~/.claude/skills/` | Only a README here; the unchanged third-party `cline-delegate` skill (MIT) lives in the pt-BR [`claude/opcional/`](../../claude/opcional/cline-delegate/), for those using the Cline CLI, [`plugin-skeleton/`](opcional/plugin-skeleton/README.md) (063: guide + example plugin/marketplace manifests, inactive) |

When installing settings or hooks, **merge** them into the existing file. Do not overwrite a project's `settings.json` blindly.
