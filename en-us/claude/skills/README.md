# Skills

Each skill is a folder `skill-name/SKILL.md`, plus supporting files if needed.

**Install:** copy the folder into `.claude/skills/` (project) or `~/.claude/skills/` (all your projects). Invocation: `/skill-name`, or Claude loads it on its own when the `description` matches — unless `disable-model-invocation: true`.

**Official format:** [Skills](https://code.claude.com/docs/en/skills). The YAML frontmatter must be the first line of the file. Most used fields: `name`, `description` (recommended), `when_to_use`, `argument-hint`, `arguments`, `disable-model-invocation`, `user-invocable`, `allowed-tools`, `paths`. The destination and source go in `metadata` (a free-form official field).

**About commands:** files in `.claude/commands/` still work, but the official docs recommend skills for new work. If a skill and a command share a name, the skill wins.

The English names below differ from the pt-BR ones (in parentheses), so both versions can be installed together. Skills in this package:

- [`process-source`](process-source/SKILL.md) (`processar-fonte`) — this repository's pipeline (destination: `user`).
- [`use-opusplan`](use-opusplan/SKILL.md) (`usar-opusplan`) — plan with Opus and execute with Sonnet to stretch the quota (destination: `user`; source 001).
- [`use-code-mode`](use-code-mode/SKILL.md) (`usar-code-mode`) — turn on the experimental Code Mode and chain tool calls in JavaScript (destination: `user`; source 002).
- [`trim-context`](trim-context/SKILL.md) (`enxugar-contexto`) — measure and trim the always-loaded context (CLAUDE.md, rules, imports), deciding what becomes a skill, rule, subfolder, hook or subagent (destination: `user`; source 004).
- [`write-handoff`](write-handoff/SKILL.md) (`registrar-handoff`) — handoff note in `HANDOFF.md` for projects shared with other agents, with templates in [`templates.md`](write-handoff/templates.md) (destination: `project`; source 005).
- [`use-mcp-skills`](use-mcp-skills/SKILL.md) (`usar-skills-pelo-mcp`) — skills, Tasks and Elicitation shipped by an MCP server or connector (destination: `user`; source 006).
- [`protect-session-cache`](protect-session-cache/SKILL.md) (`cuidar-cache-da-sessao`) — protect the prompt cache (model at the start, `/rewind` vs `/compact`, compact before a break) (destination: `user`; source 007).
- [`clean-session`](clean-session/SKILL.md) (`limpar-sessao`) — `/clear` between tasks, `/context` at the start and `@file` in the message (destination: `user`; source 008).
- [`use-rewind`](use-rewind/SKILL.md) (`usar-rewind`) — `/rewind` menu (restore or summarize a checkpoint) and what does not come back (destination: `user`; source 009).
- [`use-worktree`](use-worktree/SKILL.md) (`usar-worktree`) — isolated parallel sessions with `claude --worktree` / `-w` (destination: `user`; source 010).
- [`use-auto-memory`](use-auto-memory/SKILL.md) (`usar-auto-memory`) — Claude Code auto memory: location, `MEMORY.md` limit, `/memory` and when to use `CLAUDE.md`, a hook or `HANDOFF.md` (destination: `user`; source 013).
- [`hunt-logic-bugs`](hunt-logic-bugs/SKILL.md) (`encontrar-bugs-de-logica`) — agentic review and informal proofs for logic bugs in Claude Code (destination: `user`; source 017).
- [`delegate-and-review`](delegate-and-review/SKILL.md) (`delegar-e-revisar`) — orchestrator–implementer pattern: self-sufficient brief, delegation to a subagent or worktree, review without trusting the self-report, commit by the orchestrator (destination: `user`; source 018). The optional original Cline skill is described in [`../opcional/cline-delegate/`](../opcional/cline-delegate/README.md)
- [`offload-heavy-io`](offload-heavy-io/SKILL.md) (`desviar-io-pesado`) — offloads large-file reads and predictable boilerplate to subagents with `model: haiku`; project hooks block full reads (destination: skill at `user`, hooks at `project`; source 019)
- [`use-suitecloud-plugin`](use-suitecloud-plugin/SKILL.md) (`usar-plugin-suitecloud`) — guide to Oracle's official `netsuite-suitecloud` plugin: install, which of the 8 skills to use and the analyze → convert → validate → sandbox order; does not copy the skills (destination: `user`; source 020).
- [`convert-suitescript-21`](convert-suitescript-21/SKILL.md) (`converter-suitescript-21`) — Oracle's official checklist to convert SuiteScript 1.0 (or 2.0/2.x) to 2.1 (destination: `user`; source 021).
- [`where-to-persist-instructions`](where-to-persist-instructions/SKILL.md) (`onde-persistir-instrucoes`) — where to keep an instruction (CLAUDE.md, `paths` rule, skill, hook, style, auto memory, HANDOFF.md); an instruction is not a guarantee (destination: `user`; source 022).
- [`review-suitescript-governance`](review-suitescript-governance/SKILL.md) (`revisar-governanca-suitescript`) — governance (usage units) checklist that sends you to Oracle's official tables (destination: user; source 026).
- [`check-suitescript-compat`](check-suitescript-compat/SKILL.md) (`checar-compat-suitescript`) — guide to the `eslint-plugin-suitescript-compat` plugin (0.x, not audited; installs nothing; on demand) (destination: user; source 030).
- [`test-suitescript-jest`](test-suitescript-jest/SKILL.md) (`testar-suitescript-jest`) — Jest tests with the official `@oracle/suitecloud-unit-testing` stubs (UPL, only linked; Node 22 × 24) (destination: user; source 031).
- [`suitecloud-github-ci`](suitecloud-github-ci/SKILL.md) (`ci-suitecloud-github`) — guide + GitHub Actions template for SDF with official M2M, sandbox only (destination: user; workflow in project; source 033).
- [`validate-suitecloud-project`](validate-suitecloud-project/SKILL.md) (`validar-projeto-suitecloud`) — runs `project:validate --json` on the sandbox only when called (destination: user; source 034).
- [`review-pr-with-claude-action`](review-pr-with-claude-action/SKILL.md) (`revisar-pr-com-claude-action`) — guide to the Claude Code GitHub Action for conversion PR review (destination: user; workflow in project; source 035).
- [`modernize-with-proof`](modernize-with-proof/SKILL.md) (`modernizar-com-prova`) — guide to the official `code-modernization` plugin for conversion, with executable proof (destination: user; source 042).
- [`verify-in-sandbox`](verify-in-sandbox/SKILL.md) (`verificar-em-sandbox`) — experimental guide to `suitescript-verify` (not audited; installs nothing; on demand) (destination: user; source 043).
- [`suitescript-21-templates`](suitescript-21-templates/SKILL.md) (`modelos-suitescript-21`) — SuiteScript 2.1 skeletons per script type with valid tags and entry points (destination: user; source 045).
- [`use-goal`](use-goal/SKILL.md) (`usar-goal`) — how to write a verifiable `/goal` condition, with a stop clause (destination: user; source 046).
- [`debug-config`](debug-config/SKILL.md) (`diagnosticar-config`) — official checklist for an ignored instruction: did it load? then, is it well written? (destination: user; source 047).
- [`setup-large-repo`](setup-large-repo/SKILL.md) (`configurar-repo-grande`) — official settings for monorepos: `claudeMdExcludes`, read deny, `worktree.sparsePaths` (destination: user; source 049).
- [`use-security-guidance`](use-security-guidance/SKILL.md) (`usar-security-guidance`) — guide to the official `security-guidance` plugin (requirements, venv/pip, cost) (destination: user; source 050).
- [`use-hookify`](use-hookify/SKILL.md) (`usar-hookify`) — guide to the official `hookify` plugin (regex rules, `warn`/`block`) (destination: user; source 051).
- [`maintain-claude-md`](maintain-claude-md/SKILL.md) (`manter-claude-md`) — guide to the official `claude-md-management` plugin (audit CLAUDE.md, capture lessons, review the diff) (destination: user; source 052).
- [`review-with-code-review`](review-with-code-review/SKILL.md) (`revisar-com-code-review`) — guide to local `/code-review`, `REVIEW.md` (template included) and `/eval-builder` (destination: user; source 053).
- [`reduce-permission-prompts`](reduce-permission-prompts/SKILL.md) (`reduzir-prompts-permissao`) — guide to `/fewer-permission-prompts` and `/update-config`, with item-by-item review (destination: user; source 054).
- [`choose-permission-mode`](choose-permission-mode/SKILL.md) (`escolher-modo-permissao`) — guide to permission modes and Auto mode (`autoMode.environment`, classifier cost) (destination: user; source 055).
- [`schedule-tasks`](schedule-tasks/SKILL.md) (`agendar-tarefas`) — guide to `/loop`, Desktop tasks and cloud scheduled tasks (destination: user; source 056).
- [`use-dynamic-workflows`](use-dynamic-workflows/SKILL.md) (`usar-workflows-dinamicos`) — guide to dynamic workflows (`/workflows`, verifiers, cost) (destination: user; source 057).
- [`use-batch`](use-batch/SKILL.md) (`usar-batch`) — guide to `/batch` (independent units, worktrees, parallel cost) (destination: user; source 058).
- [`use-agent-view`](use-agent-view/SKILL.md) (`usar-agent-view`) — guide to agent view (`claude agents`, `/bg`, `/fork`; research preview; partial read) (destination: user; source 059).
- [`manage-sessions`](manage-sessions/SKILL.md) (`gerenciar-sessoes`) — guide to sessions (`--continue`, `--resume`, `--from-pr`, `/recap`, `/btw`) (destination: user; source 060).
- [`measure-skill-cost`](measure-skill-cost/SKILL.md) (`medir-custo-de-skills`) — guide to `/skill-doctor`, `/insights` and `/stats` (partial read) (destination: user; source 061).
- [`tune-autocompact`](tune-autocompact/SKILL.md) (`ajustar-autocompact`) — guide to the auto-compact window (`/autocompact`, `autoCompactWindow`) (destination: user; source 062).
- [`understand-mcp-tool-search`](understand-mcp-tool-search/SKILL.md) (`entender-tool-search-mcp`) — explains MCP tool search and its effect on context (partial read) (destination: user; source 064).
- [`use-typescript-lsp`](use-typescript-lsp/SKILL.md) (`usar-typescript-lsp`) — guide to the official `typescript-lsp` plugin (diagnostics and navigation in TS/JS) (destination: user; source 065).
- [`measure-improvement`](measure-improvement/SKILL.md) (`medir-melhoria`) — measure whether an improvement works: metric per group, quick signal, kit A/B and record (source 066/M10).
