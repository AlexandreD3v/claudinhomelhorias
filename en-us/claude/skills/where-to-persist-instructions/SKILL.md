---
name: where-to-persist-instructions
description: >
  Decides where to keep an instruction so Claude Code follows it: CLAUDE.md,
  a paths rule in .claude/rules/, a skill, a hook (guarantee), an output
  style, auto memory or HANDOFF.md, per the official docs (an instruction
  is not a guarantee). Use when Claude forgets or ignores a rule, or when
  organizing a project's instructions, such as SuiteScript 2.1 conversion.
when_to_use: >
  The user complains that Claude does not follow an instruction, wants to
  persist a process across sessions, or asks whether something belongs in
  CLAUDE.md, a rule, a skill or a hook.
argument-hint: "[instruction to persist]"
metadata:
  destination: user
  source: "022"
  url: "https://code.claude.com/docs/en/best-practices"
  accessed: "2026-12-05"
  mirror-of: onde-persistir-instrucoes
---

# where-to-persist-instructions

The official docs' rule: CLAUDE.md, rules, skills and output style are **context** (Claude tends to follow them). Only a **hook** is a guarantee. If you keep adding emphasis to a CLAUDE.md line, it belongs in a hook.

## Decision

| The instruction… | Goes to | SuiteScript 2.1 example |
| --- | --- | --- |
| must not fail and can be checked by text or command | **hook** (`PreToolUse`/`PostToolUse`, exit 2 blocks; `onFailure: "block"`) | no `nlapi*` in an `@NApiVersion 2.1` file (`block-nlapi-in-21` hook) |
| applies only to some files | a **rule** in `.claude/rules/` with `paths` (loads when Claude touches a matching file) | 2.1 conventions for `.js` under `FileCabinet/SuiteScripts/` (`suitescript-21-rules.md`) |
| applies to the whole project, short | **CLAUDE.md** (under ~200 lines) | 2.1 target, process order, where the map is |
| is a procedure used now and then | a **skill** (only its description stays in context until used) | `convert-suitescript-21`, `use-suitecloud-plugin` |
| is the answer format | an **output style** (with `keep-coding-instructions: true` to keep the coding instructions) | conversion report (`ss21-conversion-report`) |
| is the state of an ongoing task | **HANDOFF.md** (source 005) | scripts already converted, open items |
| is something Claude found out on its own | **auto memory** (Claude decides; the first 200 lines / 25 KB load) | do not rely on it for a mandatory rule |

## Cautions

- An `@file` inside CLAUDE.md loads along at startup: it does not save context (source 004). To load only when needed, use a `paths` rule or a skill.
- A hook only catches what can be checked mechanically; it cannot tell whether converted logic is right. Combine with review and a sandbox test.
- Conflicting instructions: Claude may pick either. Keep one source per rule and point to it.
- Check what loaded with `/memory` and `/context`; hooks with `/hooks`.

Source: 022 (official docs: best practices, memory, hooks, output styles). Not tested in Claude Code.
