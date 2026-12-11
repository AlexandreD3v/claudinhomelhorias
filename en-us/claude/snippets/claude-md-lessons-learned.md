<!--
Install destination: project (./CLAUDE.md, plus a lessons-learned.md file at the project root)
Source: 037 — https://www.linkedin.com/posts/florencia-meil%C3%A1n-65b74512_claudecode-ai-netsuitedev-activity-7424098385919401984-Bk4E (post by Florencia Meilán, Oracle NetSuite PM, Feb 2, 2026; personal practice, not official) ; https://code.claude.com/docs/en/memory — accessed 2026-12-11 (America/Sao_Paulo)
Not tested in Claude Code.
When to use: Claude repeats the same mistake across sessions. The docs ask for a CLAUDE.md under ~200 lines; so lessons live in a
separate file, imported with @, not in the CLAUDE.md body.
-->

## Lessons learned

- Lessons live in @lessons-learned.md (one mistake per line: what happened, the rule that prevents it, the date).
- When I correct a mistake that is already there, or a new one that repeated, add a line to that file before moving on.
- If a lesson became a fixed rule, move it to `.claude/rules/` or a hook and delete it here.
