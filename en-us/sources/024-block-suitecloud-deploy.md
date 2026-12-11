# Source 024 — Block SuiteCloud deploy, upload and account setup in Claude Code

- **URL:** https://seamset.com/guides/ai-suitescript-development
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Seamset (guia comunitário) + documentação oficial de hooks do Claude Code
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/024-bloquear-deploy-suitecloud.md`](../../fontes/024-bloquear-deploy-suitecloud.md)

## Summary

The Seamset guide recommends the agent never deploys or sets up accounts: a person does that. Here it becomes a `PreToolUse` hook on `Bash` (source 011 pattern) that exits 2 on `project:deploy` without `--dryrun`, `file:upload` and `account:setup`, plus `deny` rules for upload and setup. The guide itself admits that matching command text is fragile.

## What was read

- Guide [https://seamset.com/guides/ai-suitescript-development](https://seamset.com/guides/ai-suitescript-development) (community): section on limiting what the agent runs in the SuiteCloud CLI.
- [Hooks](https://code.claude.com/docs/en/hooks): `PreToolUse`, exit 2 blocks and shows stderr to Claude.
- Permissions docs: `Bash(command *)` syntax; deny beats allow.

## Actionable insights

### Insight 1 — a person deploys and sets up accounts

- **Action:** install the hook and block in the SuiteCloud project
- **When it matters:** whenever Claude Code runs in a project with an authenticated `suitecloud`
- **Artifact type:** hook + settings block
- **Install destination:** project
- **Source section:** Seamset (guide); hooks docs
- **Checked against official docs:** yes for exit-2 and deny semantics; the blocked commands are the community source's choice

## Artifacts produced

- [`en-us/claude/hooks/block-suitecloud-deploy.sh`](../claude/hooks/block-suitecloud-deploy.sh) + [`block-suitecloud-deploy-block.json`](../claude/hooks/block-suitecloud-deploy-block.json) (project; tested with simulated JSON)

## Conflicts

- **Hook × deny:** a `deny` on `Bash(suitecloud project:deploy *)` would also block `--dryrun` (deny beats allow). So deploy stays in the hook only, which allows `--dryrun`; upload and setup are in both the hook and deny.
- **Real protection × text matching:** the source admits `sh -c`, a full path or a script the agent writes slip through. Oracle recommends not giving production credentials to the agent; the hook is one layer, not the guarantee.

## Open items

Test in a real session with `suitecloud` installed. Check whether `npm run deploy` (a package.json script) needs its own rule in your project.
