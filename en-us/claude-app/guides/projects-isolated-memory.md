# Projects in the Claude app with isolated memory

**Install destination:** `app-claude` (Claude app on Mac, Windows or claude.ai; Cowork needs the latest Claude Desktop).

<!-- Source 014. Accessed 2026-12-02 14:17 (America/Sao_Paulo).
     - https://support.claude.com/en/articles/14116274-organize-your-tasks-with-projects-in-claude-cowork (Help Center, “Updated yesterday” when collected)
     - https://claude.com/docs/cowork/guide/projects (Cowork docs)
     - https://support.claude.com/en/articles/11817273-use-claude-s-chat-search-and-memory-to-build-on-previous-context
     Status: NOT tested in the Claude app. The two official pages disagree on where a project lives (see “Official conflict”). pt-BR: claude-app/guias/projetos-com-memoria-isolada.md -->

A project groups work with its own instructions, context and memory. What Claude learns in one project does not carry over to other projects. But by default the project still uses your account memory (chats outside projects), and what comes up in it can show up outside. To isolate it fully there is a toggle.

## What a project has (Help Center)

- **Instructions:** tone, formatting, rules for every task in the project.
- Its own **scheduled tasks**.
- **Context:** a local folder, a linked chat project, or a URL.
- **Memory:** Claude remembers context from the project's tasks.

Account instructions apply to every conversation; project instructions only inside it.

## Create

In Projects, in the left sidebar, the “+” button: **Start from scratch**, **Import from project** (brings files and instructions from a chat project; one at a time) or **Use an existing folder**.

## Isolate the memory

1. Open the project's page.
2. Under **Memory**, turn off **Use account memory**.

Per the memory article: in a project, Claude uses the project's memory alongside your memory from chats outside projects, never memory from other projects; new memory is saved to the project and, with memory on, can be referenced outside it. Turning the toggle off separates it fully.

For a single chat without memory inside the project (there is no incognito in projects): “+” menu → turn off **Memory** before the first message. That chat uses neither your memory nor the project's (source 015).

## Official conflict: where the project lives

The two official pages say different things. Both sides:

- **Help Center (“Organize your tasks with projects in Claude Cowork”):** projects work the same way in Cowork and in Claude. New projects created in Cowork **are saved to your account** (you can pick them up on other devices). Claude Desktop **moves to your account** the projects created from a local folder: name, description, instructions (including Google Drive links) and a copy of the memory, if memory is on, move; folders, files and earlier sessions **stay on your computer**, nothing is uploaded or deleted. On Pro, Max and Ultra this happens in Desktop; on Team and Enterprise once “Chat and Cowork unified” is on; without it, a local-folder project stays on the computer. Sharing: Team and Enterprise, “Can view” / “Can edit” (projects on the new version, beta, cannot be shared). The article says it describes “classic projects”.
- **Cowork docs (“Organize work with projects”):** “Projects live on your computer. They aren't synced to the cloud or shared with other people.” A Cowork project is distinct from a claude.ai project: one lives only on your computer and holds local folders, not shareable; the other lives in your account and, on Team/Enterprise, can be shared. You can link a claude.ai project into a Cowork project, without merging. Archiving deletes the metadata (name, instructions, links, memory), not the folders.

**This repository's recommendation (not official):** use the project and the memory toggle; before assuming the project is (or is not) in your account, check your version: if the message box no longer shows “Chat” and “Cowork”, you have the new experience and the Help Center says steps may differ. Open the project on another device to see whether it is there.

Another official nuance: the memory article says memory is shared between Chat and Cowork **in the cloud**, and that Cowork sessions running locally don't use memory.

## Limits

- Classic projects are not available in Claude Code (the new version, beta, works there where it is turned on).
- Cowork on desktop: all paid plans. Web and mobile: Pro, Max, Ultra, Team (beta) and Enterprise when an owner enables it.

## How to test (when testing)

1. Create a project, turn off **Use account memory** and say something memorable inside it.
2. In a chat outside the project, ask about it: it should not come up.
3. Open the app on another device and see whether the project is there (this decides which side of the conflict applies to you).

Not tested in this checkout.
