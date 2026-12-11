---
name: review-pr-with-claude-action
description: >
  Guide to the Claude Code GitHub Action for reviewing SuiteScript
  conversion PRs: install, review workflow with the code-review plugin,
  permissions and cost.
when_to_use: >
  When the user wants automatic PR review, @claude on GitHub, or asks how to
  connect Claude to GitHub Actions.
argument-hint: ""
metadata:
  destination: user
  source: "035"
  url: "https://code.claude.com/docs/en/github-actions"
  accessed: "2026-12-11"
  mirror-of: revisar-pr-com-claude-action
---

# review-pr-with-claude-action

A guide to review SuiteScript conversion PRs with the [Claude Code GitHub Action](https://github.com/anthropics/claude-code-action), per the [official docs](https://code.claude.com/docs/en/github-actions).

## Install

- Quick: in Claude Code, `/install-github-app` (github.com repositories only). It installs the app, saves the secret (`ANTHROPIC_API_KEY` or `CLAUDE_CODE_OAUTH_TOKEN`) and creates the workflows.
- Manual: install the app, create the secret and copy [`examples/claude.yml`](https://github.com/anthropics/claude-code-action/blob/main/examples/claude.yml) into `.github/workflows/`. It answers `@claude` in issues and PRs.

## Automatic PR review

The docs show a workflow with `plugins: "code-review@claude-plugins-official"` and `prompt: "/code-review:code-review --comment …"`, permissions `contents: read`, `pull-requests: read`, `issues: read` and `id-token: write` (required by the action). Keep the `claude_args` line with `--allowedTools "mcp__github_inline_comment__create_inline_comment"`, or inline comments won't post.

## For SuiteScript conversion

- The action's Claude reads the repository's `CLAUDE.md`: keep the `claude-md-suitescript-conversion` snippet (source 022) and the rules there.
- Ask the review for: 2.1 annotation, leftover `nlapi*`, governance (source 026 skill), Jest tests (source 031).

## Care

- Each run uses API credit or subscription quota.
- In a public repository, fork PRs get no secrets.
- Automatic review is not a sandbox test.
