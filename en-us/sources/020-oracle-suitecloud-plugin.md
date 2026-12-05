# Source 020 — official NetSuite SuiteCloud plugin and Oracle skills (SuiteScript 2.1)

- **URL:** https://claude.com/marketplace/plugins/netsuite-suitecloud
- **Accessed:** 2026-12-05 20:01 (America/Sao_Paulo)
- **Author / site:** Oracle NetSuite. The plugin page on Anthropic's marketplace; the manifest `anthropic/netsuite-suitecloud/.claude-plugin/plugin.json` (version 1.0.0, UPL 1.0 license) in the `oracle/netsuite-suitecloud-sdk` repo, branch `ai-plugins-dist`, commit `23793a10a9bb557c684c5cb8a97f926eb3463f12` (the one the `marketplace.json` of `anthropics/claude-plugins-official` points to); the `netsuite-suitescript-upgrade` `SKILL.md` on `master` (`25488efa43523be7dccb9fe6bbefdbd8ae7a5806`); Oracle Help Center: [install the plugin](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0721031816.html) and [upgrade skill](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0818030029.html).
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/020-oracle-plugin-suitecloud.md`](../../fontes/020-oracle-plugin-suitecloud.md)

## Summary

Oracle publishes the `netsuite-suitecloud` plugin on Anthropic's official marketplace, with 8 skills: `netsuite-owasp-secure-coding`, `netsuite-sdf-project-documentation`, `netsuite-sdf-roles-and-permissions`, `netsuite-sdf-safe-guide`, `netsuite-suitescript-learning`, `netsuite-suitescript-records-reference`, `netsuite-suitescript-upgrade` and `netsuite-uif-spa-reference`. For conversion, the core piece is `netsuite-suitescript-upgrade`: modes `analyze`, `convert`, `explain` and `validate`, options `--dry-run`, `--annotated` and `--verbose`, and the target is **always SuiteScript 2.1**. The skills were not copied into this repository (UPL would allow it; the decision is to point to them): the artifact is a guide on when to use each one and in what order.

## What was read

- The plugin's marketplace page and its manifest at the commit above (skill list from the `skills/` tree).
- The `netsuite-suitescript-upgrade` `SKILL.md` (modes, options, declared coverage: 125+ API mappings, 34 objects, 13 unmapped APIs, 16 breaking-change categories).
- Oracle Help Center: plugin install (`/plugin install netsuite-suitecloud@claude-plugins-official`, or `/plugin` → Discover, with a User/Project/Local scope; a plugin installed from the Code tab only works in Claude Code, Cowork needs a separate install) and the upgrade skill page (workflow, validation checklist, sample commands).
- Official Claude Code docs: [discover plugins](https://code.claude.com/docs/en/discover-plugins) and [skills](https://code.claude.com/docs/en/skills) (a plugin skill shows up as `/<plugin>:<skill>`).

## Actionable insights

### Insight 1 — Install the official plugin and use its skills in the right order (C1)

- **Action:** install the plugin with `/plugin install netsuite-suitecloud@claude-plugins-official` (pick the scope in the panel). To convert: `analyze` (inventory and risks) → `convert --annotated` (or `--dry-run` first) → `validate` → functional test in a sandbox. Use `explain <1.0 API>` for a one-off question and `netsuite-suitescript-records-reference` for record and field IDs instead of guessing.
- **When it matters:** every 1.0 → 2.1 conversion batch in Claude Code.
- **Artifact type:** skill (a guide pointing to Oracle's skills)
- **Install destination:** `user`
- **Source section:** the upgrade skill page (“workflow”, “validation checklist”, examples) and the `SKILL.md`.
- **Checked against official docs:** yes for install and the namespaced name (Claude Code docs); the skills' behavior is as Oracle states it, not tested here.

### Insight 2 — Know what the other skills cover (C10)

- **Action:** in an SDF project, `netsuite-sdf-safe-guide` (SAFE practices) and `netsuite-sdf-roles-and-permissions` (roles and permissions) before deploying; `netsuite-owasp-secure-coding` when reviewing converted code; `netsuite-sdf-project-documentation` to document the project; `netsuite-suitescript-learning` for study; `netsuite-uif-spa-reference` only for UIF/SPA.
- **When it matters:** after conversion (review, security, deploy).
- **Artifact type:** the same skill as insight 1
- **Install destination:** `user`
- **Source section:** the plugin's `skills/` tree and the repo's skill list.
- **Checked against official docs:** the list yes (manifest and tree at the cited commit); each skill's content was not tested.

## Artifacts produced

- `en-us/claude/skills/use-suitecloud-plugin/SKILL.md` — destination: `user` (`mirror-of: usar-plugin-suitecloud`).
- pt-BR original: `claude/skills/usar-plugin-suitecloud/SKILL.md`.

## Conflicts

- **Skill names in Oracle's example × the real folders.** The `settings` example in the upgrade skill's `SKILL.md` names `netsuite-sdf-leading-practices` and `netsuite-suitescript-reference`; the real folders (plugin and repo) are `netsuite-sdf-safe-guide` and `netsuite-suitescript-records-reference`. One side: Oracle's text. Other side: what actually exists to install. Use the real names in permission rules.
- **How to invoke.** Oracle shows `/netsuite-suitescript-upgrade analyze …` (standalone skill). Installed through the plugin, the Claude Code docs say the skill shows up as `/netsuite-suitecloud:netsuite-suitescript-upgrade`. Both are right, each for its install mode.
- **2.0/2.x × 2.1.** The skill converts 1.0, 2.0 and 2.x always to 2.1. For 2.0/2.x server scripts, Oracle asks you to first test the account's 2.1 execution preferences in a sandbox and only then change the annotation. See source 021.
- **Static validation × functional test.** `validate` is a static check; Oracle itself says it does not replace functional testing and not to change production just because the conversion finished without errors.
- **Source 006** (skills over MCP) and **source 004** (trim context): complementary. The plugin's 8 skills enter the skill list; install at project scope if only the NetSuite repos need them.

## Open items

- Not tested in Claude Code (no Claude Code in this session). Still to check: the namespaced name in `/`, running `analyze` and `validate` on a test script, and the modes and options.
