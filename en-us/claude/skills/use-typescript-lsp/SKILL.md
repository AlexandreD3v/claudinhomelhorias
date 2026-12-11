---
name: use-typescript-lsp
description: >
  Guide to the official typescript-lsp plugin: install the language server,
  enable the plugin and check diagnostics and navigation in .ts and .js.
when_to_use: >
  When the project is JavaScript or TypeScript (SuiteScript included) and
  the user wants fewer type errors and fewer whole-file reads.
argument-hint: ""
metadata:
  destination: user
  source: "065"
  url: "https://github.com/anthropics/claude-plugins-official/tree/main/plugins/typescript-lsp"
  accessed: "2026-12-11"
  mirror-of: usar-typescript-lsp
---

# use-typescript-lsp

Sources: [typescript-lsp](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/typescript-lsp) and [Code intelligence](https://code.claude.com/docs/en/plugins/code-intelligence).

## Install

```bash
npm install -g typescript-language-server typescript
```

Then, in a terminal session: `/plugin install typescript-lsp@claude-plugins-official`.

## What you get

Live diagnostics, go to definition and find references in `.ts`, `.tsx`, `.js`, `.jsx`, `.mts`, `.cts`, `.mjs`, `.cjs`. The server starts on the first edit of a file with one of those extensions.

## Check it

Ask Claude to introduce a type error and fix it; the diagnostic should show in the conversation. In cloud sessions, the server doesn't start.

With the `@hitc/netsuite-types` types (source 032), diagnostics cover the SuiteScript 2.1 APIs.
