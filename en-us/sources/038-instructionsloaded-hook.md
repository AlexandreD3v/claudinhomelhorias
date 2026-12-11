# Source 038 — Log what entered context with the InstructionsLoaded hook

- **URL:** https://code.claude.com/docs/en/hooks
- **Accessed:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Author / site:** Documentação oficial de hooks e de diagnóstico de configuração do Claude Code
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/038-hook-instructionsloaded.md`](../../fontes/038-hook-instructionsloaded.md)

## Summary

Before blaming the model for ignoring a rule, prove it loaded. The `InstructionsLoaded` event fires when a CLAUDE.md or `.claude/rules/*.md` enters context, with the reason (`session_start`, `path_glob_match`, `compact`…). The hook only writes a log; the docs say the event has no decision control.

## What was read

- [Hooks](https://code.claude.com/docs/en/hooks): `InstructionsLoaded`, fields `file_path`, `memory_type`, `load_reason`, `globs`, `trigger_file_path`, `parent_file_path`; exit code ignored.
- [Debug your config](https://code.claude.com/docs/en/debug-your-config): `/memory` and `/context` to see what loaded.

## Actionable insights

### Insight 1 — prove the rule loaded

- **Action:** install the hook and read `.claude/loaded-instructions.log`
- **When it matters:** when a `paths` rule seems ignored
- **Artifact type:** hook + settings block
- **Install destination:** project
- **Source section:** Hooks › InstructionsLoaded
- **Checked against official docs:** yes

## Artifacts produced

- [`en-us/claude/hooks/log-loaded-instructions.sh`](../claude/hooks/log-loaded-instructions.sh) + [`log-loaded-instructions-block.json`](../claude/hooks/log-loaded-instructions-block.json) (project; tested with simulated JSON)

## Conflicts

- **Loaded × obeyed:** the log proves loading, not obedience. To guarantee, use a blocking hook (source 022).

## Open items

Test in a session: open a file under `FileCabinet/SuiteScripts/` and look for the `path_glob_match` line of the 022 rule.
