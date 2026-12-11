# How to use the artifacts (en-US)

A short guide for people who just want to install and use, without reading the analysis notes. One section per source: what it does, where to install it (with the copy command), how to invoke it and how to test it. The Portuguese version, with the same artifacts, is [`USO.md`](../USO.md). The analysis notes behind each section are in [`sources/`](sources/).

Nothing here has been tested in Claude Code or in the Claude app yet: every source is `parcial` (partial) in the [index](sources/INDEX.md). If a step does not work as described, note the version (`claude --version`) and report it.

The commands assume the repository is cloned at `~/claudinhomelhorias`:

```bash
REPO=~/claudinhomelhorias
```

Destination `user` = `~/.claude/` (all your projects). Destination `project` = `.claude/` at the project root (goes into git). On Windows, `~/.claude` is `%USERPROFILE%\.claude`. The pt-BR files use the keys `usuario` and `projeto` for the same thing.

## Name map

The English names differ on purpose: both versions can be installed together in `~/.claude/` without colliding. To compare them, though, see [How to compare pt-BR and en-US](#how-to-compare-pt-br-and-en-us).

| Source | Type | en-US (`en-us/claude/`, `en-us/claude-app/`) | pt-BR (`claude/`, `claude-app/`) |
| --- | --- | --- | --- |
| 001 | skill | `use-opusplan` | `usar-opusplan` |
| 001 | settings | `settings/opusplan.example.json` | `settings/opusplan.exemplo.json` |
| 002 | skill | `use-code-mode` | `usar-code-mode` |
| 002 | settings | `settings/code-mode.example.json` | `settings/code-mode.exemplo.json` |
| 003 | app guide | `guides/install-artifact-as-app.md` | `guias/instalar-artifact-como-app.md` |
| 004 | skill | `trim-context` | `enxugar-contexto` |
| 004 | starter | `CLAUDE.md` | `CLAUDE.md` (additions) |
| 005 | snippet | `snippets/share-agents-md.md` | `snippets/compartilhar-agents-md.md` |
| 005 | skill | `write-handoff` (+ `templates.md`) | `registrar-handoff` (+ `modelos.md`) |
| 006 | skill | `use-mcp-skills` | `usar-skills-pelo-mcp` |
| 006 | app guide | `guides/skills-over-mcp.md` | `guias/skills-pelo-mcp.md` |
| 007 | skill | `protect-session-cache` | `cuidar-cache-da-sessao` |
| 007 | snippet | `snippets/compact-instructions.md` | `snippets/instrucoes-de-compact.md` |
| 008 | skill | `clean-session` | `limpar-sessao` |
| 009 | skill | `use-rewind` | `usar-rewind` |
| 010 | skill | `use-worktree` | `usar-worktree` |
| 011 | hook | `hooks/protect-files.sh`, `hooks/protect-files-block.json`, `hooks/prettier-format-block.json` | `hooks/proteger-arquivos.sh`, `hooks/bloco-proteger-arquivos.json`, `hooks/bloco-formatar-prettier.json` |
| 012 | settings | `settings/deny-secrets.example.json`, `settings/strict-sandbox.example.json` | `settings/deny-segredos.exemplo.json`, `settings/sandbox-estrito.exemplo.json` |
| 013 | skill | `use-auto-memory` | `usar-auto-memory` |
| 014 | app guide | `guides/projects-isolated-memory.md` | `guias/projetos-com-memoria-isolada.md` |
| 015 | app guide | `guides/incognito-vs-memory-off.md` | `guias/incognito-vs-memoria-desligada.md` |
| 016 | app guide | `guides/use-research.md` | `guias/usar-research.md` |
| 017 | skill | `hunt-logic-bugs` | `encontrar-bugs-de-logica` |
| 018 | skill | `delegate-and-review` | `delegar-e-revisar` |
| 018 | third-party skill (optional) | `en-us/claude/opcional/cline-delegate/README.md` (README only) | `opcional/cline-delegate/` (pt-BR; original files not duplicated) |
| 019 | skill | `offload-heavy-io` | `desviar-io-pesado` |
| 019 | subagent | `cheap-reader`, `boilerplate-writer` | `leitor-barato`, `gerador-boilerplate` |
| 019 | hook | `hooks/block-large-read.sh`, `block-large-read-block.json`, `hooks/block-bash-large-read.sh`, `block-bash-large-read-block.json` | `hooks/bloquear-leitura-grande.sh`, `bloco-bloquear-leitura-grande.json`, `hooks/bloquear-cat-grande.sh`, `bloco-bloquear-cat-grande.json` |
| 020 | skill | `use-suitecloud-plugin` | `usar-plugin-suitecloud` |
| 021 | skill | `convert-suitescript-21` | `converter-suitescript-21` |
| 022 | hook | `hooks/block-nlapi-in-21.sh`, `block-nlapi-in-21-block.json` | `hooks/bloquear-nlapi-em-21.sh`, `bloco-bloquear-nlapi-em-21.json` |
| 022 | rule | `rules/suitescript-21-rules.md` | `rules/regras-suitescript-21.md` |
| 022 | skill | `where-to-persist-instructions` | `onde-persistir-instrucoes` |
| 022 | snippet | `snippets/claude-md-suitescript-conversion.md` | `snippets/claude-md-conversao-suitescript.md` |
| 022 | output style | `ss21-conversion-report` | `relatorio-conversao-ss21` |
| 023 | app guide | `guides/netsuite-connector-and-conversion-project.md` | `guias/conector-netsuite-e-projeto-de-conversao.md` |
| 024 | hook | `hooks/block-suitecloud-deploy.sh`, `block-suitecloud-deploy-block.json` | `hooks/bloquear-deploy-suitecloud.sh`, `bloco-bloquear-deploy-suitecloud.json` |
| 025 | settings | `settings/deny-netsuite-mcp-writes.example.json` | `settings/negar-escrita-mcp-netsuite.exemplo.json` |
| 026 | skill | `review-suitescript-governance` | `revisar-governanca-suitescript` |
| 026 | rule | `rules/suitescript-governance-rules.md` | `rules/governanca-suitescript.md` |
| 027 | subagent | `governance-reviewer` | `revisor-governanca` |
| 028 | subagent | `suitescript-inventory-agent` | `inventariar-suitescripts` |
| 029 | hook | `hooks/run-suitescript-eslint.sh`, `run-suitescript-eslint-block.json` | `hooks/rodar-eslint-suitescript.sh`, `bloco-rodar-eslint-suitescript.json` |
| 030 | skill | `check-suitescript-compat` | `checar-compat-suitescript` |
| 031 | skill | `test-suitescript-jest` | `testar-suitescript-jest` |
| 032 | hook | `hooks/protect-compiled-js.sh`, `protect-compiled-js-block.json` | `hooks/proteger-js-compilado.sh`, `bloco-proteger-js-compilado.json` |
| 033 | skill | `suitecloud-github-ci` (with `workflow-template.yml`) | `ci-suitecloud-github` (com `modelo-workflow.yml`) |
| 034 | skill | `validate-suitecloud-project` | `validar-projeto-suitecloud` |
| 035 | skill | `review-pr-with-claude-action` | `revisar-pr-com-claude-action` |
| 036 | hook | `hooks/reinject-handoff.sh`, `hooks/precompact-instructions.sh`, `session-memory-block.json` | `hooks/reinjetar-handoff.sh`, `hooks/instrucoes-precompact.sh`, `bloco-memoria-de-sessao.json` |
| 037 | snippet | `snippets/claude-md-lessons-learned.md` | `snippets/claude-md-licoes-aprendidas.md` |
| 038 | hook | `hooks/log-loaded-instructions.sh`, `log-loaded-instructions-block.json` | `hooks/registrar-instrucoes-carregadas.sh`, `bloco-registrar-instrucoes-carregadas.json` |
| 039 | subagent | `conversion-reviewer-memory` | `revisor-conversao-memoria` |
| 040 | rule | `rules/suitescript-query-rules.md` | `rules/consultas-suitescript.md` |
| 041 | app guide | `guides/netsuite-customtool-tools.md` | `guias/ferramentas-customtool-netsuite.md` |
| 042 | skill | `modernize-with-proof` | `modernizar-com-prova` |
| 043 | skill | `verify-in-sandbox` | `verificar-em-sandbox` |
| 044 | app project | `projects/suitescript-conversion-instructions.md` | `projetos/instrucoes-conversao-suitescript.md` |
| 045 | skill | `suitescript-21-templates` | `modelos-suitescript-21` |
| 046 | skill | `use-goal` | `usar-goal` |
| 047 | skill | `debug-config` | `diagnosticar-config` |
| 048 | status line | `statusline/status-line.sh` | `statusline/linha-status.sh` |
| 049 | skill | `setup-large-repo` | `configurar-repo-grande` |
| 050 | skill | `use-security-guidance` | `usar-security-guidance` |
| 051 | skill | `use-hookify` | `usar-hookify` |
| 052 | skill | `maintain-claude-md` | `manter-claude-md` |
| 053 | skill | `review-with-code-review` | `revisar-com-code-review` |
| 054 | skill | `reduce-permission-prompts` | `reduzir-prompts-permissao` |
| 055 | skill | `choose-permission-mode` | `escolher-modo-permissao` |
| 056 | skill | `schedule-tasks` | `agendar-tarefas` |
| 057 | skill | `use-dynamic-workflows` | `usar-workflows-dinamicos` |
| 058 | skill | `use-batch` | `usar-batch` |
| 059 | skill | `use-agent-view` | `usar-agent-view` |
| 060 | skill | `manage-sessions` | `gerenciar-sessoes` |
| 061 | skill | `measure-skill-cost` | `medir-custo-de-skills` |
| 062 | skill | `tune-autocompact` | `ajustar-autocompact` |
| 063 | plugin skeleton | `opcional/plugin-skeleton/` | `opcional/plugin-esqueleto/` |
| 064 | skill | `understand-mcp-tool-search` | `entender-tool-search-mcp` |
| 065 | skill | `use-typescript-lsp` | `usar-typescript-lsp` |
| 066 | settings (M8) | `settings/local-telemetry.example.json` | `settings/telemetria-local.exemplo.json` |
| 066 | OTel recipe (M8) | `measurement/otel/` | `medicao/otel/` |
| 066 | hook (M5) | `hooks/log-signals.sh`, `hooks/log-signals-block.json` | `hooks/registrar-sinais.sh`, `hooks/bloco-registrar-sinais.json` |
| 066 | status line (M6) | `statusline/status-line-measure.sh` | `statusline/linha-status-medicao.sh` |
| 066 | hook (M7, library) | `hooks/lib-log-block.sh` | `hooks/lib-registrar-bloqueio.sh` |
| 066 | corpus (M1) | `measurement/corpus/` | `medicao/corpus/` |
| 066 | script (M3) | `measurement/grade-result.py` | `medicao/avaliar-resultado.py` |
| 066 | script (M2) | `measurement/run-benchmark.sh` | `medicao/rodar-benchmark.sh` |
| 066 | script (M4) | `measurement/report.py` | `medicao/relatorio.py` |
| 066 | script (M9) | `measurement/collect-transcripts.py` | `medicao/coletar-transcritos.py` |
| 066 | guide (M14) | `measurement/eval-builder.md` | `medicao/eval-builder.md` |
| 066 | app guide (M12) | `guides/measure-improvements-in-the-app.md` | `guias/medir-melhorias-no-app.md` |
| 066 | skill (M10) | `measure-improvement` | `medir-melhoria` |
| 066 | template (M11) | `templates/measurement.md` | `templates/medicao.md` |
| 066 | process (M13) | `PROCESS.md`, `Medição` column in `sources/INDEX.md` | `PROCESSO.md`, coluna `Medição` do `fontes/INDICE.md` |
| repo | skill | `process-source` | `processar-fonte` |
| repo | subagent | `source-extractor` | `extrator-fonte` |
| repo | output style | `concise-en-us` | `conciso-ptbr` |
| repo | settings | `settings/settings.example.json` | `settings/settings.exemplo.json` |
| repo | hook | `hooks/example.sh`, `hooks/example-block.json` | `hooks/exemplo.sh`, `hooks/bloco-exemplo.json` |

## Source 001 — opusplan to stretch the quota

- **What it does:** the `use-opusplan` skill teaches the `opusplan` alias: Opus plans in plan mode and Sonnet executes after approval, with the official caveats (cache, shared limits).
- **Cross-reference with source 007:** each move in or out of plan mode with `opusplan` switches model and breaks the prompt cache. Turn on `/model opusplan` at the start of the session (or right after `/clear`), not in the middle of an already long conversation; details in the `protect-session-cache` skill.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/use-opusplan" ~/.claude/skills/
  ```
  Optional, to make `opusplan` the default: merge `en-us/claude/settings/opusplan.example.json` into `~/.claude/settings.json` (do not replace the file).
- **Invoke:** `/use-opusplan`, or Claude loads it on its own when you talk about quota, limits or plan mode. To use the mode itself: `/model opusplan`.
- **Test:** in a new session, type `/` and check that `use-opusplan` shows up. Run `/model opusplan`, enter plan mode, ask for a plan, approve it and check in `/status` that execution moved to Sonnet.

## Source 002 — experimental Code Mode

- **What it does:** the `use-code-mode` skill explains how to turn on Code Mode (Claude writes JavaScript that chains several tool calls), the version requirements, the limits and how to turn it off.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/use-code-mode" ~/.claude/skills/
  ```
  Optional: merge `en-us/claude/settings/code-mode.example.json` into `~/.claude/settings.json`. Never into a project's settings, which ignore the variable.
- **Invoke:** `/use-code-mode`, or automatically when talking about Code Mode. To turn it on for one session: `CLAUDE_CODE_EXPERIMENTAL_CODE_MODE=1 claude` (v2.1.323+, native build, terminal).
- **Test:** the session should show `Code Mode (experimental) is on`. Ask for a change repeated across several files and use `Ctrl+O` to see the JavaScript.

## Source 003 — install an artifact as an app (Claude app)

- **What it does:** the guide `en-us/claude-app/guides/install-artifact-as-app.md` explains "Install as app" in Claude for Mac and Windows: requirements, steps, permissions, beta limits and quota.
- **Install (app-claude):** nothing to copy. Open the guide and follow it in Claude Desktop 6.28899.0 or later.
- **Invoke:** in the app, open the artifact and choose Install as app (title menu or Share).
- **Test:** the "How to test this guide" section at the end of the guide.

## Source 004 — trim the always-loaded context

- **What it does:** the `trim-context` skill measures the context (`/context`, `/usage`, `/doctor prompt-audit`) and decides what leaves `CLAUDE.md` for a skill, a rule with `paths`, a subfolder `CLAUDE.md`, a hook or a subagent. The starter `en-us/claude/CLAUDE.md` carries two reminders about it.
- **Cross-reference with source 008:** an `@` *import* in `CLAUDE.md` does not save context (this source). `@file` *in a message* (skill `clean-session`) attaches the file for that turn only and can avoid a Read — they are different mechanisms.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/trim-context" ~/.claude/skills/
  ```
  From the starter, copy only the pieces your `CLAUDE.md` lacks.
- **Invoke:** manual only: `/trim-context` (the skill has `disable-model-invocation: true`).
- **Test:** in a project with a large `CLAUDE.md`, write down `/context`, run `/trim-context`, apply the approved triage and run `/context` again. Create a `CLAUDE.md` in a subfolder and check that it only loads when Claude reads a file there.

## Source 005 — shared folder and handoff between agents

- **What it does:** the `share-agents-md` snippet puts `@AGENTS.md` in `CLAUDE.md` so Claude Code reads the rules the other agents read. The `write-handoff` skill writes the end-of-session note at the top of `HANDOFF.md` and respects `DECISIONS.md`.
- **Install (project)**, at the root of the shared project:
  ```bash
  mkdir -p .claude/skills && cp -R "$REPO/en-us/claude/skills/write-handoff" .claude/skills/
  ```
  Create `HANDOFF.md` and `DECISIONS.md` from the templates in `write-handoff/templates.md` and paste the "Handoff between agents" block into `AGENTS.md`. If the project has a `CLAUDE.md`, paste the body of `en-us/claude/snippets/share-agents-md.md` at its top. Without a `CLAUDE.md`, Claude Code v2.1.277+ already reads `AGENTS.md` on its own.
- **Invoke:** manual only: `/write-handoff` when ending the session.
- **Test:** in a new session, `/context all` should list `CLAUDE.md` under Memory files. Run `/write-handoff`, open another session and ask "continue from the last handoff".
- **Cross-reference with source 010:** isolated parallel sessions in worktrees (`use-worktree` skill) are a different approach and do not replace the sequential handoff in this source.


## Source 006 — skills, Tasks and Elicitation over MCP

- **What it does:** the `use-mcp-skills` skill shows how to find and invoke skills that the MCP server or connector itself ships (`/server:skill`), how to follow an MCP task in `/tasks` and how to answer an Elicitation dialog, with the official limits (version, plans, where it does not apply). The `guides/skills-over-mcp.md` guide covers the same in the Claude app. File Uploads is mentioned only as a warning: it is still rolling out.
- **Install the skill (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/use-mcp-skills" ~/.claude/skills/
  ```
  The app guide is not installed by copying a file: open `en-us/claude-app/guides/skills-over-mcp.md` and follow it in the app (destination `app-claude`).
- **Invoke:** `/use-mcp-skills` when you are about to connect a server that publishes skills, or let Claude load this skill if the description matches. The *server's* skill is invoked with `/server:skill`, not with this name.
- **Test:** on Claude Code v2.1.332+ (Pro/Max/Ultra, `/login`), connect a server or connector that publishes skills; `/skills` should list `server:skill`; invoke a harmless skill. If it offers Tasks or Elicitation, follow it in `/tasks` (close `/tasks` to see the dialog). In the app, the flow is through the connector. Not tested yet; the source is `parcial`.


## Source 007 — protect the session prompt cache

- **What it does:** the `protect-session-cache` skill teaches you to set model, effort and Fast mode at the start, to use `/rewind` (not `/compact`) to undo the last turns, and to compact before a break, while the cache still holds (one hour on a subscription). It records the conflict with source 001: `opusplan` breaks the cache on every plan-mode enter/exit. The `compact-instructions.md` snippet is optional, to paste into `CLAUDE.md`.
- **Cross-reference with source 009:** the full `/rewind` menu, shortcuts and what a checkpoint does **not** restore (Bash-only changes, subagents; use Git) live in the `use-rewind` skill. This source covers only the cache side (`/rewind` keeps it; `/compact` does not).
- **Install the skill (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/protect-session-cache" ~/.claude/skills/
  ```
  Optional: paste the body of `en-us/claude/snippets/compact-instructions.md` into `~/.claude/CLAUDE.md` or the project's `CLAUDE.md`.
- **Invoke:** `/protect-session-cache`, or Claude loads it on its own when you talk about cache, `/rewind`, `/compact` or switching models mid-session.
- **Test:** in a new session, set the model at the start, run two or three turns, run `/rewind` and check that the conversation moved back. In another session, compare (in `/usage` or whatever cache signal your version shows) a mid-session `/model` versus one at the start. Not tested yet; the source is `parcial`.


## Source 008 — clean the session (/clear, /context, @ in the message)

- **What it does:** the `clean-session` skill teaches `/clear` between unrelated tasks, `/context` at the start of a new session and `@file` in the message to attach a known file. It distinguishes that `@` from an import in `CLAUDE.md` (source 004) and points `/rewind` and `/compact` to source 007.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/clean-session" ~/.claude/skills/
  ```
- **Invoke:** `/clean-session`, or Claude loads it on its own when you switch tasks, ask what is in context, or name a file without attaching it.
- **Test:** in a session with history from another task, run `/clear` and check that the history is gone and `CLAUDE.md` stayed; in a new session, `/context` once; in a request, `@` a known file. Not tested yet; the source is `parcial`.


## Source 009 — /rewind and checkpoints

- **What it does:** the `use-rewind` skill teaches the `/rewind` menu (`/undo`, `/checkpoint`, `Esc` twice): restore code and/or conversation, or summarize from a point. It includes the official limits (a Bash-only file and most subagent edits are not restored; use Git) and the cross-link with 007 (rewind keeps the cache; `/compact` does not).
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/use-rewind" ~/.claude/skills/
  ```
- **Invoke:** `/use-rewind`, or Claude loads it on its own when you want to undo edits, rewind the conversation, or ask whether rewind undoes Bash or a subagent. The Claude Code command itself remains `/rewind`.
- **Test:** in a session, ask Claude to edit a file, run `/rewind` and check the options. Then change a file **only** in Bash (without Claude having edited it first) and confirm that rewind does not restore it. Not tested yet; the source is `parcial`.


## Source 010 — parallel sessions with worktrees

- **What it does:** the `use-worktree` skill teaches `claude --worktree` (short `-w`) for isolated parallel sessions: default `.claude/worktrees/<name>/`, branch `worktree-<name>`. It covers workspace trust, `.gitignore`, `.worktreeinclude`, `EnterWorktree`, cleanup, resume, isolation, subagents (`isolation: worktree`) and how this differs from source 005 (sequential handoff in the same folder).
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/use-worktree" ~/.claude/skills/
  ```
- **Invoke:** `/use-worktree`, or Claude loads it on its own when you want parallel sessions in the same repository, to resume a worktree, to isolate subagents, or when you ask whether this replaces the source 005 handoff. The Claude Code command itself remains `claude --worktree` / `-w`.
- **Test:** in a git repository, run `claude` once (trust), then `claude --worktree teste-010` and confirm `.claude/worktrees/teste-010/` and the branch `worktree-teste-010`. Open a second session with a different name; edit a file in only one worktree and check that the main checkout and the other worktree did not change. On exit (named session), watch the cleanup prompt; resume with the session ID printed on exit. Not tested yet; the source is `parcial`.

## Source 011 — deterministic hooks

- **What it does:** `protect-files.sh` (a `PreToolUse` hook) blocks `Edit`/`Write` on `.env`, `package-lock.json` and `.git/` with exit 2; `prettier-format-block.json` (a `PostToolUse` hook) runs Prettier after each edit. Both come from the official examples. Extends source 004 (`CLAUDE.md` is not enforcement).
- **Install (project)**, at the project root (needs `jq`):
  ```bash
  mkdir -p .claude/hooks && cp "$REPO/en-us/claude/hooks/protect-files.sh" .claude/hooks/ && chmod +x .claude/hooks/protect-files.sh
  ```
  Merge `en-us/claude/hooks/protect-files-block.json` (and, optionally, `prettier-format-block.json`) into `.claude/settings.json`, without replacing the file.
- **Invoke:** automatic; check with `/hooks`.
- **Test:** ask Claude to add a comment to `.env`: it should be blocked with `Blocked:`. With Prettier, ask for a badly indented line in a JS file and see it reformatted. Not tested yet; the source is `parcial`.

## Source 012 — `permissions.deny` and `/sandbox`

- **What it does:** `deny-secrets.example.json` blocks `Read(./.env)`, `Read(./.env.local)` and `Read(./secrets/**)` in every permission mode; `strict-sandbox.example.json` turns on the sandbox without the unsandboxed retry.
- **Install:** merge `en-us/claude/settings/deny-secrets.example.json` into `.claude/settings.json` (project) and `en-us/claude/settings/strict-sandbox.example.json` into `~/.claude/settings.json` (user), or run `/sandbox` in a session. On Linux/WSL2, install `bubblewrap` and `socat`.
- **Invoke:** automatic; `/permissions` and `/sandbox` (Config tab) show the result.
- **Test:** ask “open .env” and then `cat .env`: both should be blocked. With the sandbox, ask for a command that writes outside the working directory: it should fail. Not tested yet; the source is `parcial`.

## Source 013 — Claude Code auto memory

- **What it does:** the `use-auto-memory` skill explains where Claude takes notes on its own (`~/.claude/projects/<project>/memory/MEMORY.md`), the 200-line / 25 KB limit, `/memory` to review and toggle, and when to use `CLAUDE.md`, a hook or `HANDOFF.md`.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/use-auto-memory" ~/.claude/skills/
  ```
- **Invoke:** `/use-auto-memory`, or Claude loads it on its own when you ask what it remembered or want to turn memory off.
- **Test:** say “remember that this project uses pnpm”, see “Saved 1 memory”, open `/memory` → auto memory folder; in a new session ask which package manager to use. Not tested yet; the source is `parcial`.

## Source 014 — projects in the app with isolated memory (Claude app)

- **What it does:** the guide `en-us/claude-app/guides/projects-isolated-memory.md` explains creating the project, isolating memory with “Use account memory” and the official conflict between the Help Center and the Cowork docs on sync, both sides shown.
- **Install (app-claude):** nothing to copy. Open the guide and follow it in the app.
- **Invoke:** in the app, Projects → “+”; on the project's page, Memory.
- **Test:** the guide's “How to test” section (includes opening it on another device to see which side of the conflict applies).

## Source 015 — incognito versus Memory off (Claude app)

- **What it does:** the guide `en-us/claude-app/guides/incognito-vs-memory-off.md` compares an incognito chat (out of history, retained 30 days) with turning off Memory in “+” (kept in history).
- **Install (app-claude):** nothing to copy. Open the guide and follow it in the app.
- **Invoke:** ghost icon in a new chat outside a project, or “+” → Memory before the first message.
- **Test:** the guide's “How to test” section.

## Source 016 — Research (Claude app)

- **What it does:** the guide `en-us/claude-app/guides/use-research.md` covers requirements (paid plan, web search), how to turn it on, automatic connector approval, mobile being web-only, and cost.
- **Install (app-claude):** nothing to copy. Open the guide and follow it in the app.
- **Invoke:** “+” → Research (blue indicator).
- **Test:** the guide's “How to test” section.

## Source 017 — logic bugs in Claude Code

- **What it does:** the `hunt-logic-bugs` skill teaches the two simple techniques from the Anthropic article: agentic review (source plus compile/run tests, findings with a PoC) and an informal natural-language correctness proof. It does not start with LLM-driven fuzzing or symbolic execution.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/hunt-logic-bugs" ~/.claude/skills/
  ```
- **Invoke:** `/hunt-logic-bugs`, or Claude loads it on its own when you ask for a logic-bug review or an informal proof of an invariant. There is no built-in Claude Code command by that name: you describe the task in the session.
- **Test:** in a test repository with a known invariant, ask for the review (and, if it fits, the informal proof) and check that Claude tries to compile/run inputs and presents a verifiable PoC. Not tested yet; the source is `parcial`.

## Source 018 — delegate and review (Cline Delegate)

- **What it does:** the `delegate-and-review` skill adapts, without Cline, the orchestrator–implementer pattern: a brief that stands on its own (`brief-template.md`), delegation to a subagent (optionally with `isolation: worktree`) or to a separate session in a worktree, review **without trusting the self-report** (re-run the checks and read the diff), a commit by the orchestrator, and task queues in sequence.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/delegate-and-review" ~/.claude/skills/
  ```
- **Invoke:** `/delegate-and-review`, or Claude loads it on its own when you ask to delegate a coding task and review the result.
- **Test:** on a small task in a test repository, write the brief from the template, delegate to a subagent and check that Claude re-runs the checks and reads the diff before committing, and that the implementer does not commit. Not tested yet; the source is `parcial`.
- **Optional, the original Cline skill (project or user):** an unchanged copy of amElnagdy's `cline-delegate` skill (MIT) in the pt-BR `claude/opcional/cline-delegate/`. Only for those using the Cline CLI (`cline` authenticated, your own API key; two agents spending). **`--auto-approve` is on by default in act mode; `--plan` is the way to run read-only.** Copy command and warnings: [`claude/opcional/cline-delegate/README.md`](claude/opcional/cline-delegate/README.md). To test, start with `--plan` on a read-only task; not tested yet (there is no `cline` in this session).

## Source 019 — offload heavy I/O (shunt, vanilla Claude Code)

- **What it does:** the `offload-heavy-io` skill teaches you to take large-file reads and predictable boilerplate off the main model. Project hooks block a full read above 350 lines (`Read` and `cat`/`less`/`more`; `head -N` and `tail -n 20` pass) and ask for the `cheap-reader` subagent (`model: haiku`). `boilerplate-writer` mirrors a reference file. Haiku still spends quota; the post's 90% applies only to bulk reads in the original plugin (Portal/AiKA).
- **Install the skill and subagents (user):**
  ```bash
  mkdir -p ~/.claude/skills ~/.claude/agents
  cp -R "$REPO/en-us/claude/skills/offload-heavy-io" ~/.claude/skills/
  cp "$REPO/en-us/claude/agents/cheap-reader.md" "$REPO/en-us/claude/agents/boilerplate-writer.md" ~/.claude/agents/
  ```
- **Install the hooks (project, requires `jq`):** copy the scripts, `chmod +x`, and merge `block-large-read-block.json` and `block-bash-large-read-block.json` into `.claude/settings.json` (do not replace the file; the blocks set `onFailure: "block"`).
  ```bash
  mkdir -p .claude/hooks
  cp "$REPO/en-us/claude/hooks/block-large-read.sh" "$REPO/en-us/claude/hooks/block-bash-large-read.sh" .claude/hooks/
  chmod +x .claude/hooks/block-large-read.sh .claude/hooks/block-bash-large-read.sh
  ```
- **Invoke:** `/offload-heavy-io`, or Claude loads it on its own when a hook blocks a large read or you ask to summarize a long file / generate boilerplate from a reference. The hooks fire on their own; check with `/hooks`.
- **Test the hooks (without Claude Code):** on a file over 350 lines, the script should exit 2 for a full read and 0 for a targeted read. Example (from the checkout, `$REPO`):
  ```bash
  seq 1 400 > /tmp/large.txt
  echo '{"tool_input":{"file_path":"/tmp/large.txt"}}' | "$REPO/en-us/claude/hooks/block-large-read.sh"; echo $?
  # expected: a Blocked: ... message and exit code 2
  echo '{"tool_input":{"file_path":"/tmp/large.txt","limit":20}}' | "$REPO/en-us/claude/hooks/block-large-read.sh"; echo $?
  # expected: 0
  echo '{"tool_input":{"command":"head -100 /tmp/large.txt"}}' | "$REPO/en-us/claude/hooks/block-bash-large-read.sh"; echo $?
  # expected: 0 (targeted read; the original shunt hook blocked this case)
  echo '{"tool_input":{"command":"cat /tmp/large.txt"}}' | "$REPO/en-us/claude/hooks/block-bash-large-read.sh"; echo $?
  # expected: exit code 2
  ```
- **Test in Claude Code:** install the skill, subagents and hooks in a test project, ask for a read of a file over 350 lines and check the offload to `cheap-reader` (the whole file should not enter the main conversation). Then ask for boilerplate tests from a reference and review the generated file. Look at `/usage` and `/context`. Not yet tested in a session; the source is `parcial`.

## Source 020 — official NetSuite SuiteCloud plugin (Oracle)

- **What it does:** the `use-suitecloud-plugin` skill is a guide to the 8 skills of Oracle's `netsuite-suitecloud` plugin (it does not copy them): how to install, when to use each one, and the `analyze` → `convert` (`--dry-run`, `--annotated`) → `validate` → sandbox test order of `netsuite-suitescript-upgrade`. Target always SuiteScript 2.1.
- **Install the guide (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/use-suitecloud-plugin" ~/.claude/skills/
  ```
- **Install Oracle's plugin (in Claude Code):** `/plugin install netsuite-suitecloud@claude-plugins-official` and pick the scope (Project, if only the NetSuite repos need it).
- **Invoke:** `/use-suitecloud-plugin`; Oracle's skills show up as `/netsuite-suitecloud:<skill>` (Oracle's examples use `/<skill>`).
- **Test:** type `/` and check the namespaced name; on a test 1.0 script, run `analyze`, then `convert --dry-run` and `validate`, and compare with the source 021 checklist. Conflict to watch: Oracle's `settings` example names `netsuite-sdf-leading-practices` and `netsuite-suitescript-reference`, but the real skills are `netsuite-sdf-safe-guide` and `netsuite-suitescript-records-reference`. Not tested yet; the source is `parcial`.

## Source 021 — official SuiteScript 1.0 → 2.1 process (Oracle)

- **What it does:** the `convert-suitescript-21` skill is the Oracle Help Center checklist: structure (JSDoc, `define`, return), calls via the official map (not 1:1; 2.1 cannot call 1.0), unmapped APIs, script record, validation and sandbox. It works with or without the source 020 plugin, and serves as knowledge in an app project (source 023).
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/en-us/claude/skills/convert-suitescript-21" ~/.claude/skills/
  ```
- **Invoke:** `/convert-suitescript-21 <file>`, or Claude loads it on its own when you ask to convert a SuiteScript.
- **Test:** convert a small 1.0 script and check whether Claude follows the order, cites the map for each `nlapi*`, lists unmapped APIs and ends with what to test in a sandbox. Conflict to watch: for a 2.0/2.x server script, the skill should ask for a sandbox test of the 2.1 preferences **before** changing the annotation. Not tested yet; the source is `parcial`.

## Source 022 — instruction × hook for SuiteScript 2.1 (official steering)

- **What it does:** per the official docs, CLAUDE.md, rules, skills and styles are instructions; only a hook guarantees. The `block-nlapi-in-21` hook blocks writing a `.js`/`.ts` file that declares `@NApiVersion 2.1` and still has `nlapi*`/`nlobj*`. The `suitescript-21-rules` rule only loads for files under `FileCabinet/SuiteScripts/`. The `where-to-persist-instructions` skill decides where to keep each instruction. The `claude-md-suitescript-conversion` snippet goes into CLAUDE.md. The `ss21-conversion-report` style ends every conversion with a fixed report.
- **Install the skill and the style (user):**
  ```bash
  mkdir -p ~/.claude/skills ~/.claude/output-styles
  cp -R "$REPO/en-us/claude/skills/where-to-persist-instructions" ~/.claude/skills/
  cp "$REPO/en-us/claude/output-styles/ss21-conversion-report.md" ~/.claude/output-styles/
  ```
- **Install hook, rule and snippet (project, the hook requires `jq`):** copy the script, `chmod +x`, merge `block-nlapi-in-21-block.json` into `.claude/settings.json` (do not replace it; the block carries `onFailure: "block"`), copy the rule (adjust the `paths` to your layout) and paste the snippet from [`claude/snippets/claude-md-suitescript-conversion.md`](claude/snippets/claude-md-suitescript-conversion.md) into `CLAUDE.md`.
  ```bash
  mkdir -p .claude/hooks .claude/rules
  cp "$REPO/en-us/claude/hooks/block-nlapi-in-21.sh" .claude/hooks/ && chmod +x .claude/hooks/block-nlapi-in-21.sh
  cp "$REPO/en-us/claude/rules/suitescript-21-rules.md" .claude/rules/
  ```
- **Invoke:** the hook fires on its own (check with `/hooks`); the rule loads when Claude touches a matching file (check with `/memory`); `/where-to-persist-instructions`; the style in `/config` or `"outputStyle": "ss21-conversion-report"`.
- **Test the hook (without Claude Code):**
  ```bash
  H="$REPO/en-us/claude/hooks/block-nlapi-in-21.sh"
  jq -n --arg c $'/**\n * @NApiVersion 2.1\n */\ndefine([], () => { nlapiGetFieldValue("entity"); return {}; });' \
    '{tool_name:"Write",tool_input:{file_path:"/tmp/a.js",content:$c}}' | "$H"; echo $?
  # expected: a Blocked: ... message and code 2
  jq -n --arg c $'/**\n * @NApiVersion 2.1\n */\ndefine(["N/record"], (record) => ({}));' \
    '{tool_name:"Write",tool_input:{file_path:"/tmp/b.js",content:$c}}' | "$H"; echo $?
  # expected: 0 (clean 2.1)
  jq -n --arg c $'/**\n * @NApiVersion 1.0\n */\nfunction f(){ nlapiLoadRecord("customer", 1); }' \
    '{tool_name:"Write",tool_input:{file_path:"/tmp/c.js",content:$c}}' | "$H"; echo $?
  # expected: 0 (1.0 file without a 2.1 annotation)
  ```
- **Test in Claude Code:** in a test project with the hook, rule and snippet, ask to convert a 1.0 script and see whether the hook blocks when the annotation becomes 2.1 with `nlapi*` left, whether `/memory` shows the rule when opening a file under `FileCabinet/SuiteScripts/`, and whether the style ends with the report. Known limits: a comment with `nlapi…` in a 2.1 file also blocks; `2.0`/`2.x` with `nlapi` passes. Not tested in a session yet; the source is `parcial`.

## Source 023 — official NetSuite MCP connector and a conversion project (Claude app and Claude Code)

- **What it does:** the guide [`claude-app/guides/netsuite-connector-and-conversion-project.md`](claude-app/guides/netsuite-connector-and-conversion-project.md) explains the prerequisites (a dedicated **non-Administrator** role, preferably in a sandbox), how to connect in the app and in Claude Code, and an app Project only for conversion with isolated memory (source 014). **The connector's tools can create, update and transform records**; use it only to look up metadata and check every write before approving.
- **Install (configuracoes / app-claude):** follow the guide in the app (Add connectors, or Settings › Connectors › Add custom connector). In Claude Code:
  ```bash
  claude mcp add --transport http netsuite https://<accountid>.suitetalk.api.netsuite.com/services/mcp/v1/all
  ```
  and run `/mcp` for OAuth.
- **Test:** in the sandbox, with the dedicated role, connect and ask for a read-only SuiteQL query; note which URL worked (the FAQ says `/all`; the connect page shows `…/suiteapp/com.netsuite.mcpstandardtools`) and whether the integration record had to be enabled by hand. Do not ask for writes. Not tested yet (no NetSuite account in this session); the source is `parcial`.

## Source 024 — block SuiteCloud deploy, upload and setup

- **What it does:** the `block-suitecloud-deploy` hook exits 2 on `suitecloud project:deploy` without `--dryrun`, on `file:upload` and on `account:setup`/`account:setup:ci`. The block also has `permissions.deny` for upload and setup.
- **Install (project, requires `jq`):** copy the script, `chmod +x` and merge `block-suitecloud-deploy-block.json` into `.claude/settings.json` (don't replace it).
  ```bash
  mkdir -p .claude/hooks
  cp "$REPO/en-us/claude/hooks/block-suitecloud-deploy.sh" .claude/hooks/ && chmod +x .claude/hooks/block-suitecloud-deploy.sh
  ```
- **Invoke:** fires on its own; check with `/hooks`.
- **Test:** without Claude Code, with simulated JSON:
  ```bash
  H="$REPO/en-us/claude/hooks/block-suitecloud-deploy.sh"
  echo '{"tool_input":{"command":"suitecloud project:deploy"}}' | "$H"; echo $?   # 2
  echo '{"tool_input":{"command":"suitecloud project:deploy --dryrun"}}' | "$H"; echo $?   # 0
  echo '{"tool_input":{"command":"npx suitecloud file:upload --paths /SuiteScripts/a.js"}}' | "$H"; echo $?   # 2
  echo '{"tool_input":{"command":"suitecloud account:setup:ci"}}' | "$H"; echo $?   # 2
  echo '{"tool_input":{"command":"suitecloud project:validate --json"}}' | "$H"; echo $?   # 0
  ```
  Limit: it only matches command text. Not yet tested in a session; the source is `parcial`.

## Source 025 — deny NetSuite MCP connector writes (inactive until confirmed)

- **What it does:** `permissions.deny` fragment for the MCP tools that create and change records. **Ships inactive:** the server `REPLACE-WITH-SERVER-NAME` does not exist, and the `ns_*` names come from a community guide.
- **Install (project):** run `/mcp`, open the NetSuite server and note the server name and its write tools. Replace them in the fragment and merge the `deny` into `.claude/settings.json`. **Confirm with /mcp before enabling.**
- **Invoke:** nothing to invoke; deny applies in every permission mode.
- **Test:** after enabling, ask Claude to create a test record in the sandbox: the tool should be gone or denied; a metadata query should still work. Not yet tested in a session; the source is `parcial`.

## Source 026 — SuiteScript governance (usage units)

- **What it does:** the `review-suitescript-governance` skill costs the script from the official tables (no numbers from memory) and returns a risk table; the `suitescript-governance-rules` rule keeps the essentials in files under `FileCabinet/SuiteScripts/`.
- **Install (skill user; rule project):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/review-suitescript-governance" ~/.claude/skills/
  ```
  Rule: `mkdir -p .claude/rules && cp "$REPO/en-us/claude/rules/suitescript-governance-rules.md" .claude/rules/` (adjust the `paths`).
- **Invoke:** `/review-suitescript-governance path/to/script.js`, or let Claude call it while converting.
- **Test:** ask for a review of a script with `record.load` + `save` in a loop and check the skill points to `submitFields`/Map/Reduce and cites the table. Not yet tested in a session; the source is `parcial`.

## Source 027 — governance reviewer subagent

- **What it does:** the `governance-reviewer` subagent reads the converted script and returns a unit-risk table. It does not edit (only `Read, Grep, Glob`).
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/agents
  cp "$REPO/en-us/claude/agents/governance-reviewer.md" ~/.claude/agents/
  ```
- **Invoke:** "use governance-reviewer on FileCabinet/SuiteScripts/x.js" or `/agents`.
- **Test:** on a script with `record.load` in a loop, check the table flags the line and cites the official table. Not yet tested in a session; the source is `parcial`.

## Source 028 — script inventory subagent (idea only)

- **What it does:** the `suitescript-inventory-agent` subagent builds the `file | version | type | nlapi* | risk` table for HANDOFF.md. The npm package cited by the source is **not** installed.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/agents
  cp "$REPO/en-us/claude/agents/suitescript-inventory-agent.md" ~/.claude/agents/
  ```
- **Invoke:** "use suitescript-inventory-agent on FileCabinet/SuiteScripts".
- **Test:** on a project with mixed 1.0 and 2.x scripts, check the `nlapi` lines match `grep -n nlapi`. Not yet tested in a session; the source is `parcial`.

## Source 029 — SuiteScript ESLint as feedback (PostToolUse)

- **What it does:** after each `Write`/`Edit` on `.js`/`.ts`, the `run-suitescript-eslint` hook runs the project's `node_modules/.bin/eslint`; if lint fails, it exits 2 and Claude sees the error. Without ESLint in the project, it does nothing.
- **Install (project, requires `jq`):** install the linter (your choice; the repository installs nothing) and the hook, and merge the block into `.claude/settings.json`.
  ```bash
  npm install --save-dev eslint eslint-plugin-suitescript   # set up eslint.config.js per the plugin README
  mkdir -p .claude/hooks
  cp "$REPO/en-us/claude/hooks/run-suitescript-eslint.sh" .claude/hooks/ && chmod +x .claude/hooks/run-suitescript-eslint.sh
  ```
- **Invoke:** fires on its own; check with `/hooks`.
- **Test:** without Claude Code, with a fake ESLint:
  ```bash
  H="$REPO/en-us/claude/hooks/run-suitescript-eslint.sh"; P=$(mktemp -d); mkdir -p "$P/node_modules/.bin"
  printf '#!/bin/bash\ngrep -q BAD "${@: -1}" && { echo "1:1 error fake"; exit 1; }; exit 0\n' > "$P/node_modules/.bin/eslint"; chmod +x "$P/node_modules/.bin/eslint"
  echo "BAD();" > "$P/a.js"; echo "ok();" > "$P/b.js"
  echo "{\"tool_input\":{\"file_path\":\"$P/a.js\"}}" | CLAUDE_PROJECT_DIR="$P" "$H"; echo $?   # 2
  echo "{\"tool_input\":{\"file_path\":\"$P/b.js\"}}" | CLAUDE_PROJECT_DIR="$P" "$H"; echo $?   # 0
  echo "{\"tool_input\":{\"file_path\":\"$P/a.js\"}}" | CLAUDE_PROJECT_DIR=/tmp "$H"; echo $?   # 0 (no eslint in project)
  ```
  Not yet tested in a session; the source is `parcial`.

## Source 030 — 2.0/2.x × 2.1 compatibility (guide only)

- **What it does:** the `check-suitescript-compat` skill explains how to evaluate `eslint-plugin-suitescript-compat` (0.x, not audited) on a branch. **It installs nothing.**
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/check-suitescript-compat" ~/.claude/skills/
  ```
- **Invoke:** `/check-suitescript-compat`.
- **Test:** read the skill and follow the steps on a test branch; compare with a manual review. Not yet tested in a session; the source is `parcial`.

## Source 031 — Jest tests with Oracle's official stubs

- **What it does:** the `test-suitescript-jest` skill sets up Jest with `@oracle/suitecloud-unit-testing` and requires a green `npx jest` before "done". It records the Node 22 × 24 conflict.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/test-suitescript-jest" ~/.claude/skills/
  ```
- **Invoke:** `/test-suitescript-jest` or let Claude call it while converting.
- **Test:** on a test project, run the skill and check `npx jest` runs with the stubs. Not yet tested in a session; the source is `parcial`.

## Source 032 — TypeScript types and compiled-JS protection

- **What it does:** the `protect-compiled-js` hook blocks `Write`/`Edit` of `.js` under `FileCabinet/SuiteScripts/` when `tsconfig.json` is at the root; Claude edits the `.ts`.
- **Install (project, requires `jq`):**
  ```bash
  npm install --save-dev typescript @hitc/netsuite-types   # optional, your choice
  mkdir -p .claude/hooks
  cp "$REPO/en-us/claude/hooks/protect-compiled-js.sh" .claude/hooks/ && chmod +x .claude/hooks/protect-compiled-js.sh
  ```
  Merge `protect-compiled-js-block.json` into `.claude/settings.json`.
- **Invoke:** fires on its own; check with `/hooks`.
- **Test:** without Claude Code:
  ```bash
  H="$REPO/en-us/claude/hooks/protect-compiled-js.sh"; P=$(mktemp -d)
  echo "{\"tool_input\":{\"file_path\":\"$P/FileCabinet/SuiteScripts/a.js\"}}" | CLAUDE_PROJECT_DIR="$P" "$H"; echo $?   # 0 (no tsconfig.json)
  touch "$P/tsconfig.json"
  echo "{\"tool_input\":{\"file_path\":\"$P/FileCabinet/SuiteScripts/a.js\"}}" | CLAUDE_PROJECT_DIR="$P" "$H"; echo $?   # 2
  echo "{\"tool_input\":{\"file_path\":\"$P/ts/a.ts\"}}" | CLAUDE_PROJECT_DIR="$P" "$H"; echo $?   # 0
  ```
  Not yet tested in a session; the source is `parcial`.

## Source 033 — SuiteCloud CI in GitHub Actions (M2M)

- **What it does:** the `suitecloud-github-ci` skill explains M2M auth and the `workflow-template.yml` template runs Jest, ESLint, validate and deploy `--dryrun` against a sandbox.
- **Install (skill user; workflow project):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/suitecloud-github-ci" ~/.claude/skills/
  ```
  Workflow: `mkdir -p .github/workflows && cp "$REPO/en-us/claude/skills/suitecloud-github-ci/workflow-template.yml" .github/workflows/suitecloud-ci.yml`, then create the `SUITECLOUD_CI_PASSKEY` and `SUITECLOUD_CREDENTIALS_P12_B64` secrets (sandbox).
- **Invoke:** `/suitecloud-github-ci`.
- **Test:** open a PR in a test repository and watch the steps; `actionlint` helps check the YAML. Not yet tested in a session; the source is `parcial`.

## Source 034 — validate SuiteCloud project on demand

- **What it does:** the `validate-suitecloud-project` skill runs only when called; it confirms the sandbox auth ID, runs `project:validate --json` and summarizes errors.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/validate-suitecloud-project" ~/.claude/skills/
  ```
- **Invoke:** `/validate-suitecloud-project` (Claude does not call it on its own).
- **Test:** on an SDF project with a sandbox auth ID, call the skill and compare the summary with the raw JSON. Not yet tested in a session; the source is `parcial`.

## Source 035 — review PRs with the Claude Code GitHub Action

- **What it does:** the `review-pr-with-claude-action` skill guides installing the action and the automatic review workflow, using the repository's CLAUDE.md and conversion rules.
- **Install (skill user; workflow project):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/review-pr-with-claude-action" ~/.claude/skills/
  ```
- **Invoke:** `/review-pr-with-claude-action`.
- **Test:** in a test repository, open a PR with a leftover `nlapi` in a 2.1 file and see if the review flags it. Not yet tested in a session; the source is `parcial`.

## Source 036 — session memory with SessionStart and PreCompact

- **What it does:** `reinject-handoff` returns the start of `HANDOFF.md` as `additionalContext` on resume or compaction; `precompact-instructions` prints what compaction should keep (from `.claude/compact-instructions.md` or a default text).
- **Install (project, `reinject-handoff` requires `jq`):**
  ```bash
  mkdir -p .claude/hooks
  cp "$REPO/en-us/claude/hooks/reinject-handoff.sh" "$REPO/en-us/claude/hooks/precompact-instructions.sh" .claude/hooks/
  chmod +x .claude/hooks/reinject-handoff.sh .claude/hooks/precompact-instructions.sh
  ```
  Merge `session-memory-block.json` into `.claude/settings.json`.
- **Invoke:** they fire on their own on `/resume`, `/compact` and auto-compaction; check with `/hooks`.
- **Test:** without Claude Code:
  ```bash
  A="$REPO/en-us/claude/hooks/reinject-handoff.sh"; B="$REPO/en-us/claude/hooks/precompact-instructions.sh"; P=$(mktemp -d)
  printf "# Handoff\n- convertidos: a.js\n" > "$P/HANDOFF.md"
  echo "{}" | CLAUDE_PROJECT_DIR="$P" "$A" | jq -r .hookSpecificOutput.hookEventName   # SessionStart
  head -c 20000 /dev/zero | tr "\0" x > "$P/big.md"; echo "{}" | CLAUDE_PROJECT_DIR="$P" HANDOFF_FILE="$P/big.md" "$A" | jq -r .hookSpecificOutput.additionalContext | wc -c   # < 10000
  echo "{}" | CLAUDE_PROJECT_DIR="$P" "$B"; echo $?   # default instructions and 0
  mkdir -p "$P/.claude"; echo "Preserve X" > "$P/.claude/compact-instructions.md"; echo "{}" | CLAUDE_PROJECT_DIR="$P" "$B"   # Preserve X
  ```
  Not yet tested in a session; the source is `parcial`.

## Source 037 — lessons learned imported into CLAUDE.md

- **What it does:** the `claude-md-lessons-learned` snippet imports `@lessons-learned.md` and tells Claude to record repeated mistakes.
- **Install (project):** paste the block from [`claude/snippets/claude-md-lessons-learned.md`](claude/snippets/claude-md-lessons-learned.md) into `CLAUDE.md` and create an empty `lessons-learned.md` at the root.
- **Invoke:** nothing to invoke; it loads with CLAUDE.md (check with `/memory`).
- **Test:** correct the same mistake twice and see whether Claude adds the line. Not yet tested in a session; the source is `parcial`.

## Source 038 — log of what loaded (InstructionsLoaded)

- **What it does:** the `log-loaded-instructions` hook writes each loaded CLAUDE.md or rule to `.claude/loaded-instructions.log` (add it to `.gitignore`).
- **Install (project, requires `jq`):**
  ```bash
  mkdir -p .claude/hooks
  cp "$REPO/en-us/claude/hooks/log-loaded-instructions.sh" .claude/hooks/ && chmod +x .claude/hooks/log-loaded-instructions.sh
  ```
  Merge `log-loaded-instructions-block.json` into `.claude/settings.json`.
- **Invoke:** fires on its own; read the log.
- **Test:** without Claude Code:
  ```bash
  H="$REPO/en-us/claude/hooks/log-loaded-instructions.sh"; P=$(mktemp -d)
  echo '{"hook_event_name":"InstructionsLoaded","file_path":"/p/.claude/rules/r.md","memory_type":"Project","load_reason":"path_glob_match","trigger_file_path":"/p/a.js"}' | CLAUDE_PROJECT_DIR="$P" "$H"; echo $?   # 0
  cat "$P/.claude/loaded-instructions.log"   # time, path_glob_match, Project, /p/.claude/rules/r.md, /p/a.js
  ```
  Not yet tested in a session; the source is `parcial`.

## Source 039 — reviewer subagent with project memory

- **What it does:** the `conversion-reviewer-memory` subagent (`memory: project`) reviews conversions and accumulates codebase patterns in `.claude/agent-memory/conversion-reviewer-memory/`.
- **Install (user; memory in project):**
  ```bash
  mkdir -p ~/.claude/agents
  cp "$REPO/en-us/claude/agents/conversion-reviewer-memory.md" ~/.claude/agents/
  ```
- **Invoke:** "use conversion-reviewer-memory on x.js and check your memory".
- **Test:** review two scripts with the same defect in different sessions and see if the second shows as "seen before"; check with `git status` that nothing outside memory changed. Not yet tested in a session; the source is `parcial`.

## Source 040 — paged query rule

- **What it does:** the `suitescript-query-rules` rule keeps the official `runPaged` limits and query practices in files under `FileCabinet/SuiteScripts/`.
- **Install (project):**
  ```bash
  mkdir -p .claude/rules
  cp "$REPO/en-us/claude/rules/suitescript-query-rules.md" .claude/rules/   # adjust the paths
  ```
- **Invoke:** loads on its own when a matching file is touched (check with `/memory`).
- **Test:** ask for a query reading 5,000 records and see if Claude uses `runPaged` with a unique `ORDER BY`. Not yet tested in a session; the source is `parcial`.

## Source 041 — own CustomTool tools for the NetSuite connector

- **What it does:** the guide [`claude-app/guides/netsuite-customtool-tools.md`](claude-app/guides/netsuite-customtool-tools.md) explains how to expose to Claude only read tools you wrote.
- **Install (app-claude; code in an SDF project):** nothing to copy; follow the guide and Oracle's pages in a sandbox SDF project.
- **Invoke:** in the app or in Claude Code, through the connector tools.
- **Test:** in the sandbox, create a query tool and ask Claude to use it. Not yet tested in a session; the source is `parcial`.

## Source 042 — code-modernization plugin for conversion

- **What it does:** the `modernize-with-proof` skill guides using the official plugin for conversion, with a pilot module, a 2.1 target in the brief and executable proof in verify.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/modernize-with-proof" ~/.claude/skills/
  ```
- **Invoke:** `/modernize-with-proof`; the plugin via `/code-modernization:modernize`.
- **Test:** on a small module, run the flow and check `analysis/` and that legacy code is untouched (`git status`). Not yet tested in a session; the source is `parcial`.

## Source 043 — suitescript-verify (experimental, guide only)

- **What it does:** the `verify-in-sandbox` skill explains what the package promises and how to evaluate it safely. **It installs nothing.**
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/verify-in-sandbox" ~/.claude/skills/
  ```
- **Invoke:** `/verify-in-sandbox` (on demand).
- **Test:** read the skill; if you evaluate it, follow the steps in a disposable sandbox. Not yet tested in a session; the source is `parcial`.

## Source 044 — Project instructions for SuiteScript conversion

- **What it does:** [`claude-app/projects/suitescript-conversion-instructions.md`](claude-app/projects/suitescript-conversion-instructions.md) has the text to paste into a Project's instructions and the knowledge file list.
- **Install (projeto-claudeai):** on claude.ai, create a Project, paste the `text` block into the instructions and upload the suggested knowledge files.
- **Invoke:** chat inside the Project.
- **Test:** ask for the conversion of a short 1.0 script and check the reply follows the rules (type, limit, API list, what to test). Not yet tested in a session; the source is `parcial`.

## Source 045 — SuiteScript 2.1 skeletons per type

- **What it does:** the `suitescript-21-templates` skill gives minimal skeletons with valid tags and entry points per script type.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/suitescript-21-templates" ~/.claude/skills/
  ```
- **Invoke:** `/suitescript-21-templates` or let Claude call it when creating a script.
- **Test:** ask for a new Map/Reduce and check the tags and four entry points; upload to the sandbox. Not yet tested in a session; the source is `parcial`.

## Source 046 — /goal: a completion condition that keeps Claude working

- **What it does:** the `use-goal` skill helps write a `/goal` condition that Claude's output can prove, with a turn limit.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/use-goal" ~/.claude/skills/
  ```
- **Invoke:** `/use-goal` or let Claude call it when you ask "keep going until…".
- **Test:** run `/goal all tests in test/ pass and you pasted the output, or stop after 10 turns` in a project with tests. Not yet tested in a session; the source is `parcial`.

## Source 047 — Debug configuration that didn't take effect: /context, /memory, /hooks, /mcp, /doctor

- **What it does:** the `debug-config` skill follows the official checklist to find whether an instruction didn't load or loaded and is ignored.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/debug-config" ~/.claude/skills/
  ```
- **Invoke:** `/debug-config` or "why did you ignore X?".
- **Test:** add a rule with wrong `paths` and see if the checklist points out it is missing from `/context`. Not yet tested in a session; the source is `parcial`.

## Source 048 — status line with context and cost

- **What it does:** the `status-line` script shows `[model] ctx N% | $cost | branch` in the status line. Estimated cost.
- **Install (user, requires `jq`):**
  ```bash
  cp "$REPO/en-us/claude/statusline/status-line.sh" ~/.claude/ && chmod +x ~/.claude/status-line.sh
  ```
  Merge the block from [`claude/statusline/README.md`](claude/statusline/README.md) into `~/.claude/settings.json`.
- **Invoke:** it shows up on its own below the prompt.
- **Test:** without Claude Code:
  ```bash
  H="$REPO/en-us/claude/statusline/status-line.sh"
  echo '{"model":{"display_name":"Opus"},"context_window":{"used_percentage":42.7},"cost":{"total_cost_usd":1.234},"workspace":{"current_dir":"'"$REPO"'"}}' | "$H"
  echo "{}" | "$H"
  ```
  Expected: `[Opus] ctx 42% | $1.23 | <branch>` and `[?] ctx 0% | $0.00` (plus the branch, if the current directory is a git repository). Not yet tested in a session; the source is `parcial`.

## Source 049 — Set up Claude Code for a large repository or monorepo

- **What it does:** the `setup-large-repo` skill picks and writes the official settings for a monorepo or a codebase with lots of generated code.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/setup-large-repo" ~/.claude/skills/
  ```
- **Invoke:** `/setup-large-repo` or "Claude is reading the wrong package".
- **Test:** in a monorepo, apply `claudeMdExcludes` and check in `/context` that the excluded CLAUDE.md is gone. Not yet tested in a session; the source is `parcial`.

## Source 050 — Official security-guidance plugin: Claude reviews its own changes for vulnerabilities

- **What it does:** the `use-security-guidance` skill explains install, requirements and cost of the official plugin.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/use-security-guidance" ~/.claude/skills/
  ```
- **Invoke:** `/use-security-guidance`.
- **Test:** install the plugin in a test repository and ask for a snippet with `innerHTML =` to see the warning. Not yet tested in a session; the source is `parcial`.

## Source 051 — hookify plugin: turn an unwanted behavior into a hook with one sentence

- **What it does:** the `use-hookify` skill explains how to create, list and turn off rules with the official plugin.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/use-hookify" ~/.claude/skills/
  ```
- **Invoke:** `/use-hookify`.
- **Test:** install the plugin, run `/hookify Warn me when I use rm -rf` and check the created file and the warning. Not yet tested in a session; the source is `parcial`.

## Source 052 — claude-md-management plugin: audit CLAUDE.md and capture session lessons

- **What it does:** the `maintain-claude-md` skill explains when to use each plugin tool and how to review what it writes.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/maintain-claude-md" ~/.claude/skills/
  ```
- **Invoke:** `/maintain-claude-md`.
- **Test:** install the plugin, ask "audit my CLAUDE.md files" and review the suggestions before accepting. Not yet tested in a session; the source is `parcial`.

## Source 053 — Local /code-review with REVIEW.md and /eval-builder to tune the review

- **What it does:** the `review-with-code-review` skill guides local `/code-review`, `REVIEW.md` (template included) and `/eval-builder`.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/review-with-code-review" ~/.claude/skills/
  ```
  `REVIEW.md` template: `cp "$REPO/en-us/claude/skills/review-with-code-review/review-template.md" ./REVIEW.md` (project; commit on the default branch).
- **Invoke:** `/review-with-code-review`; the review via `/code-review`.
- **Test:** commit `REVIEW.md` on the default branch, run `git fetch` and `/code-review` on a branch with `nlapi` in a 2.1 file. Not yet tested in a session; the source is `parcial`.

## Source 054 — /fewer-permission-prompts and /update-config: fewer permission prompts, with review

- **What it does:** the `reduce-permission-prompts` skill explains both bundled skills and how to review what they write.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/reduce-permission-prompts" ~/.claude/skills/
  ```
- **Invoke:** `/reduce-permission-prompts`.
- **Test:** run `/fewer-permission-prompts` on a project with history and check the `.claude/settings.json` diff before accepting. Not yet tested in a session; the source is `parcial`.

## Source 055 — Choose the permission mode and configure Auto mode

- **What it does:** the `choose-permission-mode` skill helps pick the mode and set Auto mode's trusted environment.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/choose-permission-mode" ~/.claude/skills/
  ```
- **Invoke:** `/choose-permission-mode`.
- **Test:** run `/status` and check the starting mode; switch with Shift+Tab and see what stops prompting. Not yet tested in a session; the source is `parcial`.

## Source 056 — /loop and scheduled tasks: session, desktop and cloud

- **What it does:** the `schedule-tasks` skill picks between `/loop`, a Desktop task and a cloud task and recalls each one's limits.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/schedule-tasks" ~/.claude/skills/
  ```
- **Invoke:** `/schedule-tasks` or "check the build every 5 minutes".
- **Test:** run `/loop 5m check whether the build finished` and then ask to cancel it. Not yet tested in a session; the source is `parcial`.

## Source 057 — Dynamic workflows: many subagents driven by a rerunnable script

- **What it does:** the `use-dynamic-workflows` skill explains when a workflow pays off and how to approve, follow and save it.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/use-dynamic-workflows" ~/.claude/skills/
  ```
- **Invoke:** `/use-dynamic-workflows`.
- **Test:** ask for a small workflow (audit 5 files), approve the plan and follow it in `/workflows`. Not yet tested in a session; the source is `parcial`.

## Source 058 — /batch: large-scale change in parallel, one worktree per unit

- **What it does:** the `use-batch` skill helps decide whether the task fits `/batch` and write the instruction.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/use-batch" ~/.claude/skills/
  ```
- **Invoke:** `/use-batch`; the command via `/batch <instruction>`.
- **Test:** in a test repository, `/batch convert the scripts in src/legacy/ to 2.1` and review the plan before approving. Not yet tested in a session; the source is `parcial`.

## Source 059 — Agent view: one dashboard for background sessions

- **What it does:** the `use-agent-view` skill sums up how to open the dashboard, background sessions and copy a conversation.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/use-agent-view" ~/.claude/skills/
  ```
- **Invoke:** `/use-agent-view`.
- **Test:** run `claude agents`, dispatch a short task and attach with `Enter`. Not yet tested in a session; the source is `parcial`.

## Source 060 — Manage sessions: resume, name, resume by PR, /recap and /btw

- **What it does:** the `manage-sessions` skill recalls how to resume, name and query sessions without polluting context.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/manage-sessions" ~/.claude/skills/
  ```
- **Invoke:** `/manage-sessions`.
- **Test:** close a session, run `claude --continue` and then `/recap`. Not yet tested in a session; the source is `parcial`.

## Source 061 — Measure skills' context cost and usage: /skill-doctor, /insights, /stats

- **What it does:** the `measure-skill-cost` skill explains the tools to measure skill cost and usage before growing the package.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/measure-skill-cost" ~/.claude/skills/
  ```
- **Invoke:** `/measure-skill-cost`.
- **Test:** run `/skill-doctor` and note the most expensive, least used skills. Not yet tested in a session; the source is `parcial`.

## Source 062 — /autocompact: choose when automatic compaction happens

- **What it does:** the `tune-autocompact` skill explains where to set the auto-compact window and its effect on cost.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/tune-autocompact" ~/.claude/skills/
  ```
- **Invoke:** `/tune-autocompact`.
- **Test:** run `/autocompact 300k`, check the saved value and go back with `/autocompact auto`. Not yet tested in a session; the source is `parcial`.

## Source 063 — plugin + marketplace skeleton

- **What it does:** a guide and example manifests to later install the package with `/plugin`. **Inactive:** Claude Code reads none of it.
- **Install (repo):** nothing to install now. If Alexandre decides: create `.claude-plugin/marketplace.json` from [`marketplace.example.json`](claude/opcional/plugin-skeleton/marketplace.example.json) and the plugin folder from [`plugin.example.json`](claude/opcional/plugin-skeleton/plugin.example.json).
- **Invoke:** `/plugin marketplace add AlexandreD3v/claudinhomelhorias` (only once applied).
- **Test:** in a test clone, build the structure and run `claude plugin validate .`. Not yet tested in a session; the source is `parcial`.

## Source 064 — MCP tool search: tool definitions loaded on demand

- **What it does:** the `understand-mcp-tool-search` skill explains how tool search affects context and when it doesn't apply.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/understand-mcp-tool-search" ~/.claude/skills/
  ```
- **Invoke:** `/understand-mcp-tool-search`.
- **Test:** compare `/context` with and without `ENABLE_TOOL_SEARCH=false` in a session with several servers. Not yet tested in a session; the source is `parcial`.

## Source 065 — typescript-lsp plugin: diagnostics and go-to-definition in .ts and .js

- **What it does:** the `use-typescript-lsp` skill explains installing and testing the code intelligence plugin for TS/JS.
- **Install (user):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/en-us/claude/skills/use-typescript-lsp" ~/.claude/skills/
  ```
- **Invoke:** `/use-typescript-lsp`.
- **Test:** ask Claude to introduce and fix a type error in a `.ts` file and look for the diagnostic in the conversation. Not yet tested in a session; the source is `parcial`.

## Source 066 — Measurement kit (M1–M14)

Measures whether the other sources work: baseline, corpus, grader, report and official signals. Overview: [`measurement/README.md`](measurement/README.md). Nothing ran against real Claude Code; the tests below use simulated data or a fake `claude`. **Cost:** `/insights` and `/eval-builder` use plan quota; `--bare` uses a paid API key. `$REPO` = path to this repository.

### M8 — local OTel (inactive)

- **What it does:** turns on Claude Code's official telemetry toward a Collector on your machine, which writes metrics (cost, tokens) and events (compactions, hook blocks, skills) to a file. Prompt text is not recorded.
- **Install (user + repo):** merge [`claude/settings/local-telemetry.example.json`](claude/settings/local-telemetry.example.json) into `~/.claude/settings.json` (project settings don't apply to these variables) and follow [`measurement/otel/README.md`](measurement/otel/README.md). To turn on, change `"0"` to `"1"`.
- **Invoke:** nothing; each session sends on its own.
- **Test:** without Claude Code, syntax only:
  ```bash
jq -e .env "$REPO/en-us/claude/settings/local-telemetry.example.json" >/dev/null && echo json-ok
python3 -c "import yaml,sys; [yaml.safe_load(open(f)) for f in sys.argv[1:]]; print('yaml-ok')" "$REPO"/en-us/measurement/otel/*.y*ml
```
  Expected: `json-ok` and `yaml-ok`. With Docker and telemetry on, `data/metrics.jsonl` should get `claude_code.session.count` when a session opens. Not tested.

### M5 — signals hook

- **What it does:** writes one line to `.claude/measurement/events.jsonl` per session start (with `source`, e.g. `compact`), compaction (`trigger` auto/manual), stop, tool failure and session end. Answers "how many compactions?" and "was the 036 handoff reinjected?" without OTel.
- **Install (project, needs `jq`):** `cp "$REPO/en-us/claude/hooks/log-signals.sh" .claude/hooks/ && chmod +x .claude/hooks/log-signals.sh` and merge [`log-signals-block.json`](claude/hooks/log-signals-block.json) into `.claude/settings.json`. Coexists with the 036 hooks (same events: the arrays add up). Put `.claude/measurement/` in `.gitignore`.
- **Invoke:** automatic.
- **Test:** with simulated data:
  ```bash
H="$REPO/en-us/claude/hooks/log-signals.sh"; T=$(mktemp -d)
for j in '{"hook_event_name":"SessionStart","session_id":"s1","source":"compact"}' '{"hook_event_name":"PreCompact","session_id":"s1","trigger":"auto"}' '{"hook_event_name":"PostToolUseFailure","session_id":"s1","tool_name":"Bash"}' '{"hook_event_name":"SessionEnd","session_id":"s1","reason":"clear"}'; do
  out=$(echo "$j" | CLAUDE_PROJECT_DIR="$T" "$H"); echo "exit=$? stdout=[$out]"; done
cat "$T/.claude/measurement/events.jsonl"
```
  Expected: `exit=0 stdout=[]` four times and four JSON lines with `event`, `session_id` and each event's field. Tested in this session with simulated data; not yet in Claude Code.

### M6 — status line with a session snapshot

- **What it does:** on each update, saves the status line JSON to `~/.claude/measurement/last-<session_id>.json`; at the end the final snapshot stays (estimated cost, duration, context %, lines, cache). Then draws the 048 line.
- **Install (user, needs `jq`):** `cp "$REPO/en-us/claude/statusline/status-line-measure.sh" "$REPO/en-us/claude/statusline/status-line.sh" ~/.claude/ && chmod +x ~/.claude/status-line*.sh` and, in `~/.claude/settings.json`, point `statusLine.command` at `~/.claude/status-line-measure.sh` (block format in [`claude/statusline/README.md`](claude/statusline/README.md)).
- **Invoke:** automatic.
- **Test:** without Claude Code:
  ```bash
H="$REPO/en-us/claude/statusline/status-line-measure.sh"; T=$(mktemp -d)
J='{"session_id":"abc-1","model":{"display_name":"Opus"},"context_window":{"used_percentage":42.7},"cost":{"total_cost_usd":1.234}}'
echo "$J" | MEASURE_DIR="$T" STATUS_LINE_BASE="$REPO/en-us/claude/statusline/status-line.sh" "$H"
echo "$J" | MEASURE_DIR="$T" STATUS_LINE_BASE=/nao/existe "$H"
jq -r .cost.total_cost_usd "$T/last-abc-1.json"
```
  Expected: `[Opus] ctx 42% | $1.23` (plus the branch, if any), then `ctx 42% | $1.23` (without 048) and `1.234`. Tested in this session with simulated data.

### M7 — block log (011, 022, 024, 032)

- **What it does:** every time one of these hooks blocks, writes `time<TAB>hook<TAB>reason` to `.claude/measurement/blocks.tsv`. It's the "violations caught" metric; the ones that slipped through come from the grader (M3). Without the library, the hooks act as before.
- **Install (project):** recopy the updated hooks (`protect-files.sh`, `block-nlapi-in-21.sh`, `block-suitecloud-deploy.sh`, `protect-compiled-js.sh`) and copy `lib-log-block.sh` into the same `.claude/hooks/` folder. The settings blocks don't change. Put `.claude/measurement/` in `.gitignore`. Alternative without a local log: `num_blocking` from the OTel `hook_execution_complete` event (M8).
- **Invoke:** automatic.
- **Test:** with simulated data:
  ```bash
T=$(mktemp -d); H="$REPO/en-us/claude/hooks/block-suitecloud-deploy.sh"
for c in "suitecloud project:deploy" "suitecloud project:deploy --dryrun" "suitecloud file:upload x"; do
  printf '{"tool_input":{"command":"%s"}}' "$c" | CLAUDE_PROJECT_DIR="$T" "$H" 2>/dev/null; echo "exit=$?"; done
cat "$T/.claude/measurement/blocks.tsv"
# without the library: same exit codes, no log
S=$(mktemp -d); cp "$H" "$S/"; echo '{"tool_input":{"command":"suitecloud project:deploy"}}' | CLAUDE_PROJECT_DIR="$S" "$S/block-suitecloud-deploy.sh" 2>/dev/null; echo "exit=$?"; ls "$S/.claude" 2>&1 | head -1
```
  Expected: `exit=2`, `exit=0`, `exit=2`; two TSV lines (`deploy: …` and `upload/setup: …`); without the library, `exit=2` and no `.claude` folder. The 15 cases across the four hooks gave the same exit codes and stderr before and after the change (in this session).

### M1 — benchmark corpus

- **What it does:** eight SuiteScript 1.0 scripts written for testing (User Event, Scheduled, Suitelet, Client, RESTlet, Mass Update, email/file, library), each with an answer key; a standard prompt; canary rules C1–C5; example arms A0 and A2. See [`measurement/corpus/README.md`](measurement/corpus/README.md).
- **Install (repo):** copy `en-us/measurement/corpus/` into a test repository (not a real NetSuite project).
- **Invoke:** through the harness (M2).
- **Test:** checks the answer keys and the s08 test on the original:
  ```bash
cd "$REPO/en-us/measurement/corpus"
for g in s*/answer-key.json; do d=$(dirname "$g"); f=$(jq -r .file "$g"); n=$(grep -oE '\bnl(api|obj)[A-Z][A-Za-z0-9_]*' "$d/$f" | wc -l); echo "$d $(jq .nlapi_initial "$g") $n"; done
node --test s08-lib-calc/lib_calc.test.js 2>&1 | grep -E "^# (pass|fail)"
```
  Expected: both counts equal in each folder (4, 7, 3, 4, 4, 3, 9, 1) and `# pass 3`, `# fail 0`. Tested in this session.

### M3 — objective grader

- **What it does:** looks at the final file, not the conversation: residual `nlapi`/`nlobj` (outside comments), `@NApiVersion 2.1`, expected `@NScriptType`, canary rules C1–C5 (adherence), the corpus folder's `node --test` test, ESLint if present, and "violation that slipped through" (a 2.1 file still with `nlapi`, which the 022 hook should have stopped). Writes one CSV row.
- **Install (repo, Python 3.9+ and Node 18+):** ships with the repository; the harness (M2) calls it.
- **Invoke:** `python3 en-us/measurement/grade-result.py --dir <folder> --answer-key <corpus>/sNN-…/answer-key.json --out results.csv`.
- **Test:** the 1.0 original and the reference conversion:
  ```bash
C="$REPO/en-us/measurement/corpus/s08-lib-calc"; G="$REPO/en-us/measurement/grade-result.py"; T=$(mktemp -d)
python3 "$G" --dir "$C" --answer-key "$C/answer-key.json" --out "$T/r.csv" --meta arm=A0 script=s08 rep=1
cp "$REPO/en-us/measurement/selftest/lib_calc_21.js" "$T/lib_calc.js"
python3 "$G" --dir "$T" --answer-key "$C/answer-key.json" --out "$T/r.csv" --meta arm=A2 script=s08 rep=1
cat "$T/r.csv"
```
  Expected: row A0 with `nlapi_residual` 1, `api21` 0, `canary_pass` 0 of 3 (C2, C4 and C5 fail; C1 doesn't apply without a log call), `tests_pass` 3; row A2 with `nlapi_residual` 0, `api21` 1, `canary_pass` 4 of 4, `tests_pass` 3, `escaped_violations` 0. Tested in this session.

### M2 — A/B harness

- **What it does:** builds the arm × script × repetition matrix in random order (fixed seed), creates a clean copy per run without the answer key, applies the arm overlay, runs `claude -p` with `--output-format json`, `--model`, `--max-turns`, `--max-budget-usd`, `--no-session-persistence` and `--permission-mode acceptEdits` (all flags from the docs), saves the raw JSON and calls the grader (M3). Reads `total_cost_usd` and `session_id` (verified in the docs); `duration_ms` and `num_turns` stay empty if the JSON lacks them (not verified). Also measures wall-clock time.
- **Install (repo; bash, jq, python3, GNU coreutils — Linux or WSL):** ships with the repository. Copy `en-us/measurement/` into a test repository.
- **Invoke:** `en-us/measurement/run-benchmark.sh -c en-us/measurement/corpus -a en-us/measurement/corpus/arms.example.txt -o /tmp/bench -n 3` (pilot). **Uses real quota or API:** each run is a session; `--bare` in an arm needs `ANTHROPIC_API_KEY` (paid API) and the harness skips the arm without it. Use a clean `CLAUDE_CONFIG_DIR` to isolate `~/.claude` (see the arms file).
- **Test:** without the API, with the fake `claude`:
  ```bash
K="$REPO/en-us/measurement"; T=$(mktemp -d)
"$K/run-benchmark.sh" -c "$K/corpus" -a "$K/corpus/arms.example.txt" -o "$T" -n 2 -x | head -3
CLAUDE_BIN="$K/selftest/fake-claude.sh" "$K/run-benchmark.sh" -c "$K/corpus" -a "$K/corpus/arms.example.txt" -o "$T" -n 2 2>/dev/null
tail -n +2 "$T/results.csv" | wc -l; cut -d, -f3,12,13,21 "$T/results.csv" | sort -u
```
  Expected: three plan lines (`arm|folder|script|rep|flags`), `32` runs and, per script, `s01…s07` with `api21` 1, `nlapi_residual` > 0 and `escaped_violations` 1 (the fake only swaps the annotation) and `s08` with 0 residual and 0 violations. Tested in this session.

### M4 — A/B report

- **What it does:** reads the grader CSVs and, if asked, the Collector's OTel events (M8); shows the median (min–max) per arm for cost, time, residual `nlapi`, adherence, tests, violations, compactions and blocks; compares each arm with the baseline script by script (wins/losses/ties) and suggests `helps`, `inconclusive` or `worse`. No p-values.
- **Install (repo, Python 3.9+):** ships with the repository.
- **Invoke:** `python3 en-us/measurement/report.py <out>/results.csv --baseline A0 [--otel en-us/measurement/otel/data/events.jsonl] [--primary nlapi_residual] [--out SUMMARY.md]`.
- **Test:** with the fake `claude` and simulated OTel events:
  ```bash
K="$REPO/en-us/measurement"; T=$(mktemp -d)
CLAUDE_BIN="$K/selftest/fake-claude.sh" "$K/run-benchmark.sh" -c "$K/corpus" -a "$K/corpus/arms.example.txt" -o "$T" -n 2 2>/dev/null
python3 "$K/report.py" "$T/results.csv" --baseline A0 --otel "$K/selftest/otel-sample.jsonl"
```
  Expected: a table with A0 and A2-canaries (16 runs each); `compactions` and `blocks` with median 0 and max 1 and 2 in A0 (the simulated session); an "Against A0" section with the suggested verdict. Tested in this session; the real Collector file format was not checked.

### M9 — transcript collector (cross-check only)

- **What it does:** summarizes local transcripts per session: tokens (input, output, cache read and write, deduplicated), assistant messages, tool calls, models, first and last time (America/Sao_Paulo). Use it to cross-check OTel, the `-p` JSON or ccusage. **The format is internal and may change.**
- **Install (repo, Python 3.9+):** ships with the repository.
- **Invoke:** `python3 en-us/measurement/collect-transcripts.py [--project <name fragment>] > sessions.csv`.
- **Test:** with a simulated transcript (the second line repeats the first on purpose):
  ```bash
T=$(mktemp -d); mkdir -p "$T/-tmp-proj"; cp "$REPO/en-us/measurement/selftest/transcript-sample.jsonl" "$T/-tmp-proj/s-1.jsonl"
python3 "$REPO/en-us/measurement/collect-transcripts.py" --dir "$T"
```
  Expected: one session `s-1` with `input` 15, `output` 27, `cache_read` 1000, `cache_creation` 50, `assistant_msgs` 2, `tool_uses` 1, times `2026-12-11 18:00:00` to `18:01:00` (UTC−3). Tested in this session.

### M14 — `/code-review` eval

- **What it does:** a guide to measure review (group 017/027/035/053) with `/eval-builder`: Recall (past bugs caught) and Noise (comments on a healthy PR), before and after changing `REVIEW.md`. See [`measurement/eval-builder.md`](measurement/eval-builder.md).
- **Install (project):** nothing to copy; the command is built in (beta, v2.1.346+). Needs a subscription (not an API key) and telemetry on.
- **Invoke:** `/eval-builder` at the conversion repository root. **Uses plan quota.**
- **Test:** only in Claude Code: run once without `REVIEW.md` and check that the `Recall` and `Noise` lines appear. Not tested.

### M12 — measuring in the Claude app

- **What it does:** a protocol for what runs in the app (Project 044, connector 023, CustomTool 041): three corpus scripts, incognito without a Project versus the Project with instructions, 3 repetitions, the M3 grader on the saved answers and a manual rubric (turns, corrections, ignored instructions). See [`claude-app/guides/measure-improvements-in-the-app.md`](claude-app/guides/measure-improvements-in-the-app.md).
- **Install (app-claude):** nothing; it's a guide.
- **Invoke:** follow the guide in the app.
- **Test:** do one round (1 script × 2 conditions) and check that the grader reads the saved file. Not tested.

### M10 — skill `measure-improvement`

- **What it does:** walks through measuring a source or group: hypothesis, primary metric per group, quick signal (`/usage`, `/context`, `/skill-doctor`, the M5–M7 and 038 logs), an A/B benchmark when worth it, and recording the verdict. Warns before using quota.
- **Install (user):** `cp -R "$REPO/en-us/claude/skills/measure-improvement" ~/.claude/skills/`.
- **Invoke:** `/measure-improvement 022` or ask "is this helping?".
- **Test:** `/measure-improvement 036` should propose adherence/retention as the metric, mention `events.jsonl` and the 038 log, and ask before running the harness. Not tested.

### M11 — measurement template and results

- **What it does:** `templates/measurement.md` standardizes each measurement (hypothesis, arms, baseline used, N, cost, result, verdict, threats); `measurement/results/` keeps the files and `SUMMARY.md`; `templates/source.md` gained the "Measurement" section.
- **Install (repo):** already in the repository.
- **Invoke:** copy the template to `measurement/results/YYYY-MM-DD-NNN-slug.md` after each measurement.
- **Test:** `grep -c "^## Measurement" "$REPO/en-us/templates/source.md"` should print `1` and `ls "$REPO/en-us/measurement/results"` should list `README.md` and `SUMMARY.md`. Tested in this session.

### M13 — `Medição` column and publishing criterion

- **What it does:** the index gained the `Medição` column (all older sources as `not measured`) and `PROCESS.md` now requires a measurement verdict, besides push and test, for `publicado`.
- **Install (repo):** already in the repository.
- **Invoke:** when closing a source, fill the column and the note's "Measurement" section (skill `measure-improvement`).
- **Test:** `grep '^| \[0' "$REPO/en-us/sources/INDEX.md" | grep -vc '| not measured |$'` should print `0` (every row ends with the new column) and `grep -c 'not measured' "$REPO/en-us/sources/INDEX.md"` should print `66`. Tested in this session.

## The repository's own tools

They do not come from an external source; they serve the pipeline. `process-source` (skill, user) and `source-extractor` (subagent, user) process a new link following the [guide](SITE-ANALYSIS-GUIDE.md): install with `cp -R "$REPO/en-us/claude/skills/process-source" ~/.claude/skills/` and `cp "$REPO/en-us/claude/agents/source-extractor.md" ~/.claude/agents/`, and invoke with `/process-source <url>` in this repository's checkout. The `concise-en-us` style (user) goes into `~/.claude/output-styles/` and is turned on with `/output-style` or `"outputStyle": "concise-en-us"` in settings.

## How to compare pt-BR and en-US

Goal: see, in your own use, whether the English version uses less context or is followed better than the Portuguese one. There is no official number on this; you have to measure.

**Isolate the two versions.** With both installed together, the descriptions of the auto-invoked skills (`use-opusplan`/`usar-opusplan`, `use-code-mode`/`usar-code-mode`, `use-mcp-skills`/`usar-skills-pelo-mcp`, `protect-session-cache`/`cuidar-cache-da-sessao`, `clean-session`/`limpar-sessao`, `use-rewind`/`usar-rewind`, `use-worktree`/`usar-worktree`, `use-auto-memory`/`usar-auto-memory`, `hunt-logic-bugs`/`encontrar-bugs-de-logica`, `delegate-and-review`/`delegar-e-revisar`, `offload-heavy-io`/`desviar-io-pesado`, `use-suitecloud-plugin`/`usar-plugin-suitecloud`, `convert-suitescript-21`/`converter-suitescript-21`, `where-to-persist-instructions`/`onde-persistir-instrucoes`, `review-suitescript-governance`/`revisar-governanca-suitescript`, `test-suitescript-jest`/`testar-suitescript-jest`, `suitecloud-github-ci`/`ci-suitecloud-github`, `review-pr-with-claude-action`/`revisar-pr-com-claude-action`, `modernize-with-proof`/`modernizar-com-prova`, `suitescript-21-templates`/`modelos-suitescript-21`, `use-goal`/`usar-goal`, `debug-config`/`diagnosticar-config`, `setup-large-repo`/`configurar-repo-grande`, `use-security-guidance`/`usar-security-guidance`, `use-hookify`/`usar-hookify`, `maintain-claude-md`/`manter-claude-md`, `review-with-code-review`/`revisar-com-code-review`, `reduce-permission-prompts`/`reduzir-prompts-permissao`, `choose-permission-mode`/`escolher-modo-permissao`, `schedule-tasks`/`agendar-tarefas`, `use-dynamic-workflows`/`usar-workflows-dinamicos`, `use-batch`/`usar-batch`, `use-agent-view`/`usar-agent-view`, `manage-sessions`/`gerenciar-sessoes`, `measure-skill-cost`/`medir-custo-de-skills`, `tune-autocompact`/`ajustar-autocompact`, `understand-mcp-tool-search`/`entender-tool-search-mcp`, `use-typescript-lsp`/`usar-typescript-lsp`, `measure-improvement`/`medir-melhoria`, `process-source`/`processar-fonte`) enter the skill list twice, and Claude may pick either one. To compare, install one language at a time, or use one config directory for each (it may ask you to log in again):

```bash
CLAUDE_CONFIG_DIR=~/.claude-ptbr claude   # only the pt-BR artifacts installed here
CLAUDE_CONFIG_DIR=~/.claude-enus claude   # only the en-US artifacts installed here
```

**Keep everything else equal:** same project, same model (`/model`), same Claude Code version, a new session (or `/clear`) for each run and the same request. The request language matters too: compare pt-BR with a Portuguese request and en-US with an English request and, to isolate the artifact's effect, also run en-US with a Portuguese request.

**What to observe:**

| Criterion | How to measure |
| --- | --- |
| Tokens | `/context` at session start (skill list and Memory files) and after invoking the skill; `/usage` for the approximate attribution per skill. Compare the same artifact in both languages. |
| Adherence | Did the auto-invoked skill trigger on the right request? Did it follow the steps (for example, `trim-context`/`enxugar-contexto` measured before proposing; `write-handoff`/`registrar-handoff` wrote at the top and did not commit)? Did it respect the caveats (no savings promise)? |
| Quality | Correct commands and paths, response language as expected, clarity, how many corrections you had to ask for. |

Log each run in one line: date, `claude --version`, model, artifact language, request language, task, `/context` tokens (before and after), adherence (yes, partial, no), quality (1 to 5) and notes. Two or three runs per artifact show the trend; a single run can mislead.
