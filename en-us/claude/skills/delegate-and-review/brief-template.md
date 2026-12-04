# Brief template (source 018)

**Install destination:** `user` (sits beside `SKILL.md`, in `~/.claude/skills/delegate-and-review/`).

Block structure adapted from `references/writing-the-brief.md` in the `cline-delegate` skill (amElnagdy, MIT). The implementer sees only the text you send and what it discovers in the working tree: what is neither in the brief nor in the repository does not exist for it. Paste the repository constraints (`AGENTS.md`, `CLAUDE.md`) that matter for this task.

```xml
<task>
One or two sentences: the concrete job and where it lives. Then the specifics: current
state, what to change and, explicitly, what NOT to touch (this prevents unrelated refactors).
</task>

<verification_loop>
Run these before finishing and fix anything they surface, do not just report it:
  <the project's real test command>
  <the project's real lint/format command>
  <the project's real build/typecheck command>
Confirm the working tree shows only the intended changes.
</verification_loop>

<action_safety>
Keep changes scoped to the task. No unrelated refactors, renames, or cleanup unless required
for correctness. Do NOT run git add or git commit: the orchestrator commits after reviewing.
Leave the work uncommitted in the working tree.
</action_safety>

<structured_output_contract>
End with a report in this exact shape:
  1. What changed and why
  2. Files touched
  3. Gate outcomes (include test/lint counts)
  4. Anything you deviated on, left open, or want a decision on
</structured_output_contract>
```

Extra blocks only when the task needs them (from the original): for debugging or open-ended fixes, `<completeness_contract>` (resolve fully, not just the first plausible cause) and `<missing_context_gating>` (find missing repo facts or state what is unknown); for research or recommendations, `<research_mode>` (separate observed facts, inferences and open questions) — and delegate read-only.

## Before sending

- Discover the real checks by reading `AGENTS.md`, `CLAUDE.md`, `Makefile`, `package.json` or equivalent. “Run the tests” alone makes the implementer guess or skip.
- Audit the fact block (owner, target branch, constraints): there is no channel to correct it mid-run.
- No secrets in the brief.
- Always ask for the report: without a closing summary the edits may exist but the result is hard to review.
