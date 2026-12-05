---
name: use-suitecloud-plugin
description: >
  Guide to Oracle's official netsuite-suitecloud plugin in Claude Code: how
  to install it, which of Oracle's 8 skills to use at each step, and the
  analyze → convert → validate → sandbox order of
  netsuite-suitescript-upgrade, always targeting SuiteScript 2.1. Use when
  converting or reviewing SuiteScript with Oracle's skills. Does not copy
  the skills; points to them.
when_to_use: >
  The user wants to convert SuiteScript 1.0/2.0/2.x to 2.1 with Oracle's
  plugin, asks which Oracle skill to use, or needs to install the
  netsuite-suitecloud plugin.
argument-hint: "[script file or folder]"
metadata:
  destination: user
  source: "020"
  url: "https://claude.com/marketplace/plugins/netsuite-suitecloud"
  accessed: "2026-12-05"
  mirror-of: usar-plugin-suitecloud
---

# use-suitecloud-plugin

A guide to Oracle's official skills. They are **not** in this repository: install the plugin. Conversion target: **always SuiteScript 2.1**.

## 1. Install

- In Claude Code: `/plugin install netsuite-suitecloud@claude-plugins-official` opens the plugin panel; pick the scope (User, Project or Local). Prefer Project if only the NetSuite repos need the skills.
- Installed from the app's Code tab, the plugin only works in Claude Code; Cowork needs a separate install (Oracle).
- Installed through the plugin, a skill shows up as `/netsuite-suitecloud:<skill>`. Oracle's examples use `/<skill>` (standalone install). Check by typing `/`.

## 2. Convert (netsuite-suitescript-upgrade)

The order Oracle recommends:

1. **Inventory:** list the scripts and each one's version (`@NApiVersion`).
2. **analyze** `<file>`: 1.0 APIs used, unmapped ones and breaking changes.
3. **2.0/2.x server scripts:** before changing the annotation, test the account's 2.1 execution preferences in a sandbox.
4. **convert** `<file> --dry-run` to preview without writing; then `--annotated` to write with comments on what changed. `--verbose` gives detail. Keep script IDs, deployment behavior, custom modules and logic.
5. **explain** `<1.0 API>` for a one-off question (e.g. `explain nlapiSearchRecord`).
6. **validate** `<file>`: static check (no `@NApiVersion 1.0/2.0/2.x`, no `nlapi*`/`nlobj*`).
7. **Functional test in a sandbox.** `validate` does not replace it; do not change production just because the conversion finished without errors.

For the process without the plugin, use the `convert-suitescript-21` skill.

## 3. The plugin's other skills

| Oracle skill | When to use |
| --- | --- |
| `netsuite-suitescript-records-reference` | record, field and sublist IDs; do not guess IDs |
| `netsuite-sdf-safe-guide` | SAFE practices in an SDF project, before deploying |
| `netsuite-sdf-roles-and-permissions` | SDF roles and permissions |
| `netsuite-owasp-secure-coding` | security review of converted code |
| `netsuite-sdf-project-documentation` | document the SDF project |
| `netsuite-suitescript-learning` | learn SuiteScript |
| `netsuite-uif-spa-reference` | UIF / single-page apps only |

## Cautions

- The `settings` example in Oracle's `SKILL.md` names `netsuite-sdf-leading-practices` and `netsuite-suitescript-reference`; the real names are `netsuite-sdf-safe-guide` and `netsuite-suitescript-records-reference`. Use the real ones in permission rules.
- If the `block-nlapi-in-21` hook (source 022) is installed, switch the annotation to 2.1 last or write the whole converted file at once.

Sources: 020 (plugin and upgrade skill), 021 (official process). Not tested in Claude Code.
