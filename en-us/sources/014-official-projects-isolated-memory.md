# Source 014 — Projects in the Claude app with isolated memory

- **URL:** https://support.claude.com/en/articles/14116274-organize-your-tasks-with-projects-in-claude-cowork
- **Accessed:** 2026-12-02 14:17 (America/Sao_Paulo)
- **Author / site:** Claude Help Center (Anthropic), article “Organize your tasks with projects in Claude Cowork” (“Updated yesterday” when collected), plus the Cowork docs [Organize work with projects](https://claude.com/docs/cowork/guide/projects) and the [chat search and memory](https://support.claude.com/en/articles/11817273-use-claude-s-chat-search-and-memory-to-build-on-previous-context) article. No individual author.
- **Tema:** claude-app
- **Status:** parcial
- **pt-BR original:** [`fontes/014-oficial-projetos-memoria-isolada.md`](../../fontes/014-oficial-projetos-memoria-isolada.md)

## Summary

Each project has its own instructions, context and memory; what Claude learns in one project does not carry over to others. By default the project also uses the account memory; to isolate it, turn off **Use account memory** under Memory on the project's page. The two official pages disagree on where the project lives: the Help Center says new Cowork projects go to the account and local-folder projects are moved to the account (files stay on the computer); the Cowork docs still say the project lives only on the computer, not synced or shared.

## What was read

- Help Center “Organize your tasks with projects in Claude Cowork” (availability, create, what's included, memory, sharing, archive, local projects moved to the account, limitations).
- Cowork docs “Organize work with projects” (what a project holds, Cowork vs claude.ai, archive).
- Help Center “Use Claude's chat search and memory” (“Project memory”, per-chat memory toggle).

## Actionable insights

### Insight 1 — A project with “Use account memory” off

- **Action:** create the project (Start from scratch, Import from project or Use an existing folder), write the instructions and, if you want isolation, turn off **Use account memory**. Before counting on sync, check which behavior applies in your version.
- **When it matters:** work areas that must not mix (clients, work and personal).
- **Artifact type:** guide
- **Install destination:** app-claude
- **Source section:** “Memory in projects”, “Local projects moved to your Claude account”; Cowork docs “Cowork projects and claude.ai projects”
- **Checked against official docs:** yes (with a conflict between pages)

## Artifacts produced

- `en-us/claude-app/guides/projects-isolated-memory.md` — destination: `app-claude`. US English mirror of `claude-app/guias/projetos-com-memoria-isolada.md`.

## Conflicts between sources

- **Help Center versus Cowork docs (sync).** Help Center: projects work the same in Cowork and Claude; new Cowork projects are saved to the account; local-folder projects are moved to the account (name, description, instructions and a copy of the memory move; folders and files stay); sharing on Team/Enterprise. Cowork docs: “Projects live on your computer. They aren't synced to the cloud or shared with other people”; a Cowork project and a claude.ai project are distinct, linkable without merging. Both sides are in the guide. Likely reading (not official): the more recent Help Center describes the unified experience being rolled out; the Cowork docs describe the earlier behavior. Recommendation: check in your app version.
- **Project memory inside the memory article itself.** The current section says the project uses account memory alongside it (until you turn off the toggle); a passage for the older Settings layout, in the same article, describes each project's memory as separate from non-project chats. The guide follows the current section and the projects article.
- **Memory and local Cowork.** The memory article says Cowork sessions that run locally don't use memory; the Cowork docs describe a per-project memory store. Recorded without resolving.
- **Source 013.** Claude Code auto memory is a different feature.

## Open items

- **Not yet tested in the app.** See “How to test” in the guide.
