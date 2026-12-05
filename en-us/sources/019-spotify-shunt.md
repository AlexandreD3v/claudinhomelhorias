# Source 019 — shunt (offload heavy I/O to a cheaper model)

- **URL:** https://github.com/spotify/portal-ai-plugins/tree/main/plugins/shunt
- **Accessed:** 2026-12-05 18:22 (America/Sao_Paulo)
- **Author / site:** The `shunt` plugin (v0.2.0) in the `spotify/portal-ai-plugins` repository (Apache 2.0, author Spotify), read with `git clone --depth 1` at commit `aa252eb21df5bbf32b0beb45f84a2c03341ccad8` (October 23, 2026, 04:08 America/Sao_Paulo). README, hooks, scripts, skills and license. The screenshot that reached Alexandre was a **repost by Shubham Saboo**; the original post is by Dimitri Mazmanov (PM at Spotify), September 3, 2026, also reshared by Spotify for Backstage.
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/019-spotify-shunt.md`](../../fontes/019-spotify-shunt.md)

## Summary

The original plugin has Claude Code offload heavy I/O (reading a large file and generating boilerplate) to AiKA modes on Spotify Portal, on a cheap model (in the post: Gemini Flash; the repository does not pin a model). `PreToolUse` hooks block a full read above 350 lines and point to the `bulk-reader` skill; the `code-writer` skill has no hook. The pattern — the main model reasons, a cheap worker does the I/O and returns a summary — does not depend on Portal. Alexandre's decision: **adapt it for vanilla Claude Code**, without copying the original hooks and without a credit README for the plugin.

## What was read

- The `plugins/shunt/` directory: README, `hooks/` (`check-file-size`, `check-bash-read`, `hooks.json`), `scripts/` (`bulk-read`, `code-write`, `lib/aika.sh`), the `bulk-reader` and `code-writer` skills, evals/benchmarks and the root Apache 2.0 `LICENSE`.
- The official [subagents](https://code.claude.com/docs/en/sub-agents) docs (`model` field, `haiku` alias) and the [hooks](https://code.claude.com/docs/en/hooks) docs (`agent_type` / `agent_id` when the hook runs inside a subagent; `onFailure: "block"`).
- The public text of Dimitri Mazmanov's post (and the Spotify for Backstage reshare).

## Alexandre's decision

Adapt the pattern for vanilla Claude Code. Do not include the original plugin or a credit README with the original hooks: installing those without Portal would block large reads and leave nowhere to offload them.

## Actionable insights

### Insight 1 — Block full reads of large files and offload them to a cheaper subagent

- **Action:** install the project hooks `block-large-read` (`PreToolUse` on `Read`) and `block-bash-large-read` (`PreToolUse` on `Bash`), the `offload-heavy-io` skill and the `cheap-reader` and `boilerplate-writer` subagents (`model: haiku`). The hook lets targeted reads through (`offset`/`limit`, `head`, `head -N`, `tail -n 20`) and reads by those subagents (`agent_type`). Do not offload editing, debugging or a small file.
- **When it matters:** long files or predictable boilerplate filling the main model's context.
- **Artifact type:** skill, subagent and hook
- **Install destination:** skill and subagents at `user`; hooks at `project`
- **Source section:** the shunt README (“How it works”, “Hooks”, “What doesn't get delegated”, “Benchmarks”), the original skills, and the post (limits: editing, deep reasoning, small files).
- **Checked against official docs:** yes, for the Claude Code features cited (`PreToolUse` hooks and `onFailure`, the `agent_type` field, the `model: haiku` alias). The pattern itself is the original plugin's, not the official docs'. Haiku still spends Claude Code quota (source 001): this adaptation saves the main model's context; it does not reproduce the savings measured on Portal.

## Conflicts between the post and the repository (and attribution)

- **Attribution.** The screenshot Alexandre saw was a reshare by Shubham Saboo. The original post is by Dimitri Mazmanov (September 3, 2026).
- **“90%”.** The post talks about token savings **on bulk reads**. The original README details 82%, 94% and 94% in three scenarios (mean 90%) on a 162,000-line Java monorepo, with a `chars/4` estimate. The code-write scenario is not in that mean. That is not “Claude Code got 90% cheaper overall”. The checkout fixtures are small (the largest is 602 lines); the table's numbers are not reproduced in the clone.
- **Model.** The post names Gemini Flash. The repository names neither Gemini, Flash nor any model; the AiKA mode uses whatever the Portal instance assigns. In this adaptation the worker is the official `haiku` alias, which still counts against Claude Code quota.
- **What does not work.** The post and the README agree: editing (a summary without reliable line numbers), deep reasoning and small files. The post adds that the worker missed a thread-safety bug; the original skill asks you to verify line numbers before editing.
- **Bug in the original Bash hook.** The original README said flags for a targeted read would pass; the script blocked `head -100 large-file`. This repository's hooks fix that: windowed `head`/`tail` pass; `tail -n +1` (from line 1 to the end) is still blocked if the file is large.

## Artifacts produced

- `claude/skills/desviar-io-pesado/SKILL.md` — destination: `usuario`.
- en-US mirror: `en-us/claude/skills/offload-heavy-io/SKILL.md` (`mirror-of: desviar-io-pesado`).
- `claude/agents/leitor-barato.md` and `claude/agents/gerador-boilerplate.md` — destination: `user` (`model: haiku`).
- Mirrors: `en-us/claude/agents/cheap-reader.md` and `en-us/claude/agents/boilerplate-writer.md`.
- Hooks (project, require `jq`): `claude/hooks/bloquear-leitura-grande.sh` + `bloco-bloquear-leitura-grande.json`; `claude/hooks/bloquear-cat-grande.sh` + `bloco-bloquear-cat-grande.json`.
- Mirrors: `en-us/claude/hooks/block-large-read.sh` + `block-large-read-block.json`; `block-bash-large-read.sh` + `block-bash-large-read-block.json`.

## Conflicts between sources

- **Source 001.** Complementary (stretch quota with `opusplan`). The Haiku in this source still counts against quota; do not treat the offload as an automatic 90% saving.
- **Source 004.** Complementary (there, instructions leave the session; here, the contents of a large file do).
- **Source 011.** The same `PreToolUse`, a different target. They coexist if the JSON blocks are merged. Both need `jq`. This source adds `onFailure: "block"` to the blocks.
- **Source 017.** The reader's summary does not replace an invariant review; the post admits a worker false negative on thread-safety.
- **Source 018.** A different kind of delegation (implement and review the diff). Distrust of the self-report applies to the reader's summary.

## Open items

- **Not yet tested in Claude Code** (there is no Claude Code in this session). The hooks were tested locally with simulated input JSON (full reads blocked; `offset`/`limit`, `head -100` and `tail -n 20` pass; `tail -n +1` and `cat` on a large file are blocked; the source's subagent `agent_type` values pass). To close it in Claude Code: install the skill, subagents and hooks in a test project, ask for a read of a file over 350 lines and check the offload to `cheap-reader`, then a boilerplate task with a reference, and look at `/usage` and `/context`. Remains `parcial`.
