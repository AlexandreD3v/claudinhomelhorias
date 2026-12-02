# Source 012 — `permissions.deny` for secrets and `/sandbox` on top

- **URL:** https://code.claude.com/docs/en/best-practices
- **Accessed:** 2026-12-02 14:17 (America/Sao_Paulo)
- **Author / site:** Official Claude Code docs (Anthropic). Best practices section “Limit access with permission rules and the sandbox”, plus [Configure permissions](https://code.claude.com/docs/en/permissions) and [Configure the sandboxed Bash tool](https://code.claude.com/docs/en/sandboxing). No individual author.
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/012-oficial-deny-e-sandbox.md`](../../fontes/012-oficial-deny-e-sandbox.md)

## Summary

`deny` rules hold in every permission mode, including auto and `bypassPermissions`; that is why the `.env` rule lives there, not in `CLAUDE.md`. Rules are evaluated deny, then ask, then allow; an allow cannot carve an exception out of a deny. `Read(./.env)` blocks the Read tool (and, best-effort, Grep/Glob and `@file`), also blocks Edit/Write on the same path and, in a Bash command Claude Code can analyze, `cat`, `head`, `tail`, `sed`, `tee` and redirections. It does not catch a script that opens the file, nor `grep -r .`. Auto mode is a classifier and can be wrong. For an OS-level limit, turn on the sandbox (`/sandbox` or `sandbox.enabled: true`): it restricts Bash, PowerShell and Monitor on macOS, Linux and WSL2 (native Windows: no sandbox) and picks up `Read` deny and `WebFetch(domain:...)` rules. The docs ask for both for anything security-related. Strict mode (`allowUnsandboxedCommands: false`, Overrides tab) turns off the request to retry outside the sandbox.

## What was read

- [Best practices](https://code.claude.com/docs/en/best-practices), “Limit access with permission rules and the sandbox” and “Choose who a rule applies to”.
- [Configure permissions](https://code.claude.com/docs/en/permissions): rule order, “Read and Edit”.
- [Configure the sandboxed Bash tool](https://code.claude.com/docs/en/sandboxing): what it restricts, what runs outside, Get started, modes, strict mode, relation to permissions.

## Actionable insights

### Insight 1 — `deny` for secrets in the project settings

- **Action:** merge `deny-secrets.example.json` into `.claude/settings.json` (official example: `Read(./.env)`, `Read(./.env.local)`, `Read(./secrets/**)`). Deny rules in project settings apply right away, for everyone in the repository (allow waits for the trust dialog). Test: ask Claude to open `.env` with Read; Claude Code blocks it.
- **When it matters:** a file that must never enter the context.
- **Artifact type:** settings
- **Install destination:** project
- **Source section:** Best practices; permissions “Read and Edit”
- **Checked against official docs:** yes

### Insight 2 — Strict sandbox on top

- **Action:** run `/sandbox` (pick auto-allow or regular permissions; `/sandbox` saves to `.claude/settings.local.json`), or merge `strict-sandbox.example.json` into `~/.claude/settings.json` for all projects. `allowUnsandboxedCommands: false` = strict mode. By default, if the platform does not support the sandbox or dependencies are missing, Claude Code runs unsandboxed; `sandbox.failIfUnavailable: true` makes it exit at startup. Linux/WSL2 need `bubblewrap` and `socat`. Outside the sandbox: file and web tools (they follow permission rules), hooks, local MCP servers and commands you type with `!` (in most sessions).
- **When it matters:** real security against a script or `curl` the deny rule does not match.
- **Artifact type:** settings
- **Install destination:** user (or local project via `/sandbox`)
- **Source section:** sandboxing “Get started”, “Sandbox modes”, “Turn off the retry with strict sandbox mode”
- **Checked against official docs:** yes

## Artifacts produced

- `en-us/claude/settings/deny-secrets.example.json` — destination: `project` (merge into `.claude/settings.json`).
- `en-us/claude/settings/strict-sandbox.example.json` — destination: `user` (merge into `~/.claude/settings.json`).
- US English mirrors of `claude/settings/deny-segredos.exemplo.json` and `sandbox-estrito.exemplo.json`.

## Conflicts between sources

- **Repo `settings.example.json` versus the official example.** The starter already had `Read(.env)` and `Read(.env.*)`. Both sides stand: `Read(.env)` without `./` follows gitignore and matches `.env` at any depth (permissions docs); the official example uses `./` and lists `.env.local` and `secrets/**`. The new fragment follows the official one; the starter was not changed.
- **Source 011 and source 012.** Complementary (see 011). No conflict between the official pages.

## Open items

- **Not yet tested in Claude Code.** To close it: with the deny, ask “open .env” and see the block; `cat .env` too; turn on `/sandbox`, check Config and ask for a command that writes outside the working directory (it should fail).
