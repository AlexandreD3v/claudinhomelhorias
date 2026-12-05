# Source 022 — official Claude Code steering: instruction × hook (applied to SuiteScript 2.1)

- **URL:** https://code.claude.com/docs/en/best-practices
- **Accessed:** 2026-12-05 20:01 (America/Sao_Paulo)
- **Author / site:** Anthropic. Official Claude Code docs: [best practices](https://code.claude.com/docs/en/best-practices), [memory and rules](https://code.claude.com/docs/en/memory), [hooks](https://code.claude.com/docs/en/hooks), [output styles](https://code.claude.com/docs/en/output-styles), [.claude directory](https://code.claude.com/docs/en/claude-directory); the article [Steering Claude Code: skills, hooks, rules, subagents and more](https://claude.com/resources/articles/steering-claude-code-skills-hooks-rules-subagents-and-more).
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/022-anthropic-steering-instrucoes.md`](../../fontes/022-anthropic-steering-instrucoes.md)

## Summary

Anthropic separates **instruction** (CLAUDE.md, rules in `.claude/rules/`, skills, output style: context Claude tends to follow) from **guarantee** (a hook: always runs, and with `onFailure: "block"` blocks the action if the hook itself fails). The best practices page says that if you keep adding emphasis to a CLAUDE.md line, it belongs in a hook. Rules with `paths` only load when Claude touches a matching file; CLAUDE.md should stay under ~200 lines; a custom output style drops the default coding instructions unless it has `keep-coding-instructions: true`. Applied to conversion to SuiteScript 2.1: what must not fail (no `nlapi*` in a 2.1 file) goes into a hook; the 2.1 conventions go into a path rule; the rest into a short CLAUDE.md snippet and a report style.

## What was read

- The pages above: loading of CLAUDE.md and `@` imports (they load along, up to 4 hops), rules with `paths`, auto memory (200 lines / 25 KB), hook input (`tool_name`, `tool_input`), exit 2 blocks, the `onFailure` field, output style frontmatter (`name`, `description`, `keep-coding-instructions`).

## Actionable insights

### Insight 1 — Hook that blocks `nlapi*`/`nlobj*` in a 2.1 file (C3)

- **Action:** install the project hook `block-nlapi-in-21` (`PreToolUse` on `Write|Edit`, `.js`/`.ts` only). It blocks when the resulting file declares `@NApiVersion 2.1` and still has a 1.0 call; it lets an untouched 1.0 file and a clean 2.1 file through. Consequence: switch the annotation to 2.1 **last**.
- **When it matters:** conversion sessions where Claude “forgets” a 1.0 call.
- **Artifact type:** hook
- **Install destination:** `project`
- **Source section:** best practices (deterministic × non-deterministic) and hooks (`PreToolUse`, exit 2, `onFailure`).
- **Checked against official docs:** yes for the mechanism. Script tested locally with simulated JSON (below); not tested inside Claude Code.

### Insight 2 — Path rule with the 2.1 conventions (C4)

- **Action:** `.claude/rules/suitescript-21-rules.md` with `paths` on the `.js` files under `FileCabinet/SuiteScripts/` (adjust to your layout). It only loads when Claude reads or edits one of those files.
- **Artifact type:** rule
- **Install destination:** `project`
- **Checked against official docs:** yes (memory, “path-specific rules”). The rule's content comes from source 021.

### Insight 3 — Where to persist each instruction (C5)

- **Action:** skill `where-to-persist-instructions`: decides between CLAUDE.md, a `paths` rule, a skill, a hook, an output style, auto memory and HANDOFF.md, with SuiteScript examples.
- **Artifact type:** skill
- **Install destination:** `user`
- **Checked against official docs:** yes (memory, best practices, output styles).

### Insight 4 — Short CLAUDE.md snippet for conversion projects (C7)

- **Action:** a snippet with the essentials (2.1 target, process order, where the map is, what never to do), under 200 lines, pointing to the rule and the hook instead of repeating them.
- **Artifact type:** snippet
- **Install destination:** `project`
- **Checked against official docs:** yes (CLAUDE.md size and role).

### Insight 5 — Output style for a conversion report (C8)

- **Action:** the `ss21-conversion-report` style with `keep-coding-instructions: true`: every conversion answer ends with swapped APIs, unmapped ones, risks and what to test in a sandbox.
- **Artifact type:** output style
- **Install destination:** `user`
- **Checked against official docs:** yes (output styles). It is an instruction, not a guarantee.

## Artifacts produced

- Hook (project, requires `jq`): `en-us/claude/hooks/block-nlapi-in-21.sh` (mode 100755) + `en-us/claude/hooks/block-nlapi-in-21-block.json`. pt-BR: `claude/hooks/bloquear-nlapi-em-21.sh` + `bloco-bloquear-nlapi-em-21.json`.
- Rule (project): `en-us/claude/rules/suitescript-21-rules.md`. pt-BR: `claude/rules/regras-suitescript-21.md`.
- Skill (user): `en-us/claude/skills/where-to-persist-instructions/SKILL.md`. pt-BR: `claude/skills/onde-persistir-instrucoes/SKILL.md`.
- Snippet (project): `en-us/claude/snippets/claude-md-suitescript-conversion.md`. pt-BR: `claude/snippets/claude-md-conversao-suitescript.md`.
- Output style (user): `en-us/claude/output-styles/ss21-conversion-report.md`. pt-BR: `claude/output-styles/relatorio-conversao-ss21.md`.

## Local hook test (simulated JSON)

Run in this session with both scripts (pt-BR and en-US), same results: `Write` 2.1 with `nlapiGetFieldValue` → exit 2; clean 2.1 `Write` → 0; 1.0 `Write` with `nlapiLoadRecord` → 0; `Edit` on a 1.0 file → 0; `Edit` that changes `@NApiVersion 2.0` to `2.1` with `nlapi*` left → 2; `Edit` that removes the last `nlapi*` from a 2.1 file → 0; `.md` with 2.1 and `nlapi` → 0; `@NApiVersion 2.x` with `nlapi` → 0 (outside the hook's scope).

## Conflicts

- **Instruction × guarantee.** CLAUDE.md, rules, skills and styles are followed most of the time, not always; only the hook guarantees. One side (Anthropic): move into a hook what you keep reinforcing. Other side: a hook only catches what text can check; it cannot tell whether the converted logic is right.
- **Hook limits.** A comment with `nlapi…` in a 2.1 file also blocks (false positive). `2.0`/`2.x` with `nlapi` passes. For `Edit`, the result is approximated (file without `old_string` + `new_string`).
- **Source 004.** An `@` import in CLAUDE.md does not save context (it loads along); a `paths` rule does, because it only loads by path.
- **Source 011.** The same pattern (`jq`, exit 2, `onFailure: "block"`) with another target; the blocks merge under `PreToolUse`.
- **Source 013.** Auto memory does not replace a rule or a hook: Claude decides what to note, and only the first 200 lines / 25 KB load.

## Open items

- Nothing tested inside Claude Code: path rule loading, the hook blocking in a real session, the style active in `/config`.
