# Project instructions: SuiteScript 1.0 → 2.1 conversion

**Install destination:** `projeto-claudeai` (paste the block below into a claude.ai Project's instructions).

<!-- Source 044. Accessed 2026-12-11 17:59 (America/Sao_Paulo).
     - https://support.claude.com/en/articles/9517075-what-are-projects
     - https://support.claude.com/en/articles/9519177-how-can-i-create-and-manage-projects
     Status: NOT tested. Project knowledge size limits were not read; check the articles.
     pt-BR original: claude-app/projetos/instrucoes-conversao-suitescript.md -->

## Text to paste into the Project instructions

```text
You convert SuiteScript 1.0 to 2.1. Rules:
- Always target @NApiVersion 2.1 with define and the right N/ modules. Change the annotation last.
- No nlapi*/nlobj* in the result. If there is no direct equivalent, say so and propose the alternative.
- Before the code, state the script type, its unit limit and what could blow it (load/save loop → submitFields or Map/Reduce).
- Use the Project knowledge files as the source; if information is missing, ask instead of guessing.
- Deliver: the converted script, the list of swapped APIs (before → after) and what to test in the sandbox.
- Never say you tested: you don't run code in the account.
```

## Suggested knowledge files

- Official conversion checklist (link to the Oracle page from source 021 or paste your own summary; don't paste Oracle text in bulk).
- The team's 1.0 → 2.1 API map.
- Two or three approved before/after examples.
- Project conventions (names, logging, error handling).

## Notes

- Projects isolate context and, if set up, memory (source 014; guide [`projects-isolated-memory`](../guides/projects-isolated-memory.md)).
- The source 023 guide describes the conversion project with the connector; this file is the ready text.
