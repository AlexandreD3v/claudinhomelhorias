---
name: offload-heavy-io
description: >
  Offloads heavy I/O from the main model: a hook blocks full reads of large
  files and redirects to a reader subagent (haiku model) that returns a
  summary; another subagent generates boilerplate from a reference file. Use
  when reading files over 350 lines, asking a question across several files,
  or generating predictable tests, config or stubs. Do not use it to edit,
  debug or decide architecture.
when_to_use: >
  The user wants to save context or quota when reading large files or
  generating predictable boilerplate, or a hook blocked a full read and
  asked for this flow.
argument-hint: ""
metadata:
  destination: user
  source: "019"
  url: "https://github.com/spotify/portal-ai-plugins/tree/main/plugins/shunt"
  accessed: "2026-12-05"
  mirror-of: desviar-io-pesado
---

# offload-heavy-io

**Install destination:** `user` (`~/.claude/skills/offload-heavy-io/`). The subagents go in `~/.claude/agents/`. The hooks are **project**-level (see below).

Skill from this repository (source 019): an adaptation, **without Spotify Portal/AiKA and without the original hooks**, of the pattern in Spotify's `shunt` plugin (Apache 2.0, repository `spotify/portal-ai-plugins`). The pattern is: the main model reasons; a cheaper model does the heavy I/O and returns a summary. This version uses Claude Code subagents with `model: haiku` (the official alias).

## When not to use

- **Editing:** the summary does not carry reliable line numbers. Use the Read tool with `offset` and `limit` on the exact slice, or windowed `head`/`tail`.
- **Debugging, invariants, concurrency:** the original post reports that the worker missed a thread-safety bug the main model caught immediately. For logic bugs, use `hunt-logic-bugs` (source 017).
- **A small file** (at most 350 lines, or the configured threshold): offloading does not pay off.
- **Architectural decisions:** those stay with you, in the main conversation.

## The flow

1. If the project hooks are installed, a full-file `Read` (or `cat`/`less`/`more`, or `tail -n +1`) above the threshold is blocked and stderr asks for this flow. Targeted reads **pass**: `offset`/`limit`, `head`, `head -N`, `tail -n 20`.
2. To ask or summarize, invoke the `cheap-reader` subagent (mirror of `leitor-barato`) with the question and the paths. It reads the file in its own context and returns only the summary. Do not trust a line number or exact value without checking the slice.
3. For boilerplate (tests, config, stubs, docstrings) where more than 80% is predictable from a reference file, invoke the `boilerplate-writer` subagent (mirror of `gerador-boilerplate`) with the spec, the reference file and the output path. Review what comes back: the original skill asked for a surgical review of the ~5–20% that needs judgment.
4. Hooks also run inside subagents (official docs). That is why they allow a pass when `agent_type` is `cheap-reader`, `leitor-barato`, `boilerplate-writer` or `gerador-boilerplate`. If you rename the subagent, update the list in the hooks.

## Cost (this is not “90% of the bill”)

`model: haiku` on the subagents is the official alias documented in the subagents reference. Haiku **still spends Claude Code quota** (source 001). What you save is the main model's context: the large file does not enter the conversation. The “90%” in the post and in the original README is the mean of three **bulk-read** scenarios in the original plugin (a worker outside Claude, via Portal/AiKA). Do not repeat that figure for this adaptation, and do not treat it as measured until you test it in your session (`/usage`, `/context`).

## Install

Skill and subagents (user):

```bash
mkdir -p ~/.claude/skills ~/.claude/agents
cp -R "$REPO/en-us/claude/skills/offload-heavy-io" ~/.claude/skills/
cp "$REPO/en-us/claude/agents/cheap-reader.md" "$REPO/en-us/claude/agents/boilerplate-writer.md" ~/.claude/agents/
```

Hooks (project; requires `jq`). Copy the scripts, `chmod +x`, and **merge** the two JSON blocks into `.claude/settings.json` (do not replace the file). The blocks set `onFailure: "block"`: if the hook breaks (jq missing, for example), the tool is denied.

```bash
mkdir -p .claude/hooks
cp "$REPO/en-us/claude/hooks/block-large-read.sh" "$REPO/en-us/claude/hooks/block-bash-large-read.sh" .claude/hooks/
chmod +x .claude/hooks/block-large-read.sh .claude/hooks/block-bash-large-read.sh
```

Merge [`block-large-read-block.json`](../../hooks/block-large-read-block.json) and [`block-bash-large-read-block.json`](../../hooks/block-bash-large-read-block.json). Check with `/hooks`. Optional threshold, in the settings `env` block: `OFFLOAD_IO_MIN_LINES` (or `DESVIAR_IO_MIN_LINHAS`), default 350.

## Relation to other sources

- **001** (`use-opusplan`): complementary — there you stretch quota during planning; here you take heavy I/O out of the expensive model's context. The Haiku in this skill still counts against quota.
- **004** (`trim-context`): complementary — there, instructions leave the session; here, the contents of a large file do.
- **011** (`PreToolUse` hooks): the same mechanism, a different target. Both need `jq` and can coexist if the blocks are merged, not overwritten.
- **017** (`hunt-logic-bugs`): the reader's summary does not replace an invariant review.
- **018** (`delegate-and-review`): a different kind of delegation (implement a task and review the diff). Here the target is cheap I/O. 018's distrust of the self-report applies to the reader's summary.

## Limits

- The Bash hooks do not interpret quotes; a path with spaces may be parsed wrong. Prefer the Read tool with `offset`/`limit`, or the subagent.
- `head` with a huge `-n` still passes (it is a window, but it can be almost the whole file). Do not use that to bypass the hook.
- Without the hooks, the skill still holds: ask for the subagent explicitly. Without the subagent, the hook alone only blocks and has nowhere to offload to — install both.
