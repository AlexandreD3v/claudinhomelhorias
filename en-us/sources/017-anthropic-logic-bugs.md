# Source 017 — Finding logic bugs without general-purpose oracles

- **URL:** https://www.anthropic.com/research/finding-logic-bugs
- **Accessed:** 2026-12-03 20:47 (America/Sao_Paulo)
- **Author / site:** Anthropic research article (“Finding logic bugs without general-purpose bug oracles”, December 2, 2026). Frontier Red Team: Marius Fleischer, Alex Matrosov, Nicholas Carlini, Milad Nasr.
- **Tema:** claude-code
- **Status:** parcial
- **pt-BR original:** [`fontes/017-anthropic-bugs-de-logica.md`](../../fontes/017-anthropic-bugs-de-logica.md)

## Summary

Logic bugs violate a program’s implicit invariants and usually do not trip classic oracles (crashes, invalid memory access). The research tests ways to use LLMs to find them, on a set of 21 historical bugs (SQLite, zstd, brotli, image-png) and then on 0-days. The main result is actionable in Claude Code: simple techniques — agentic review in the standard harness (Claude Code) and informal natural-language correctness proofs — outperformed LLM oracles for fuzzing and symbolic execution. With agentic review, Claude rediscovered 11 of the 21 bugs with no hints; the complex techniques rediscovered none in the same “blind” setting. The authors’ recommendation: apply these two simple techniques to your own codebases first, before investing in specialized tooling.

## What was read

- The full article at https://www.anthropic.com/research/finding-logic-bugs (introduction, methods, the four techniques, results, 0-days in Caliptra, macOS, the Rust compiler and eBPF, conclusion and appendix).

## Actionable insights

### Insight 1 — Agentic review in Claude Code, with source and tests

- **Action:** point Claude Code at the repository with the task of identifying logic bugs (invariant violations, not only crashes or memory-safety issues). Give it source access and the ability to compile and run test inputs. Ask that a finding come with a concrete input that triggers the incorrect behavior (a PoC). If you already know invariants or properties the code should uphold, provide them: in the “informed” experiment, testing the hypothesis was the easy part (20–21 of 21 bugs); the hard part, in the blind setting, is forming the hypothesis from the source alone. More capable models did better at that; even recent ones still benefit from human help generating useful invariants.
- **When it matters:** reviewing code where “wrong” is not a crash, but breaking a domain rule (TOCTOU, a trust check, type safety, a verifier).
- **Artifact type:** skill
- **Install destination:** user
- **Source section:** “Agentic code review”, “Results”, “Conclusion”
- **Checked against official docs:** the article is Anthropic research, not a product page; the skill does not invent a Claude Code command or flag the article does not name.

### Insight 2 — An informal correctness proof as a tool to surface bugs

- **Action:** ask the agent for a natural-language correctness proof (theorems, definitions, assumptions, lemmas) of an invariant or property of the target — in the article, for example, “proving that safe Rust is type-safe”. The proof need not be formally correct or error-free: it is a tool for the agent to surface bugs. Each claim the proof depends on that cannot be discharged from the code becomes a concrete input (PoC). In the article this technique performed similarly to agentic review and was the one used for the Rust compiler and eBPF verifier findings.
- **When it matters:** when there is a clear property to “prove” (type safety, verifier soundness), or when an open-ended review does not reach the invariants.
- **Artifact type:** skill
- **Install destination:** user
- **Source section:** “Informal correctness proofs”; Rust and eBPF 0-days
- **Checked against the article:** yes

## Out of scope for this batch

- A recipe for fuzzing with LLM-generated asserts, or for symbolic execution with an LLM-generated harness: in the blind setting they rediscovered none of the 21; when they “succeeded” in the informed setting, it was the LLM spotting the bug during source review and forcing the path, not the specialized engine. The skill records the result and does not teach those pipelines.
- Step-by-step write-ups of the CVEs and 0-days (Caliptra, macOS, Rust, eBPF): the note records that the techniques found real bugs that were reported or fixed; the skill does not reproduce exploitation.
- Literal prompts: the article describes the tasks, it does not publish a canonical prompt. The skill does not invent one.

## Artifacts produced

- `en-us/claude/skills/hunt-logic-bugs/SKILL.md` — destination: `user` (`~/.claude/skills/hunt-logic-bugs/`). US English mirror of `encontrar-bugs-de-logica`.

## Conflicts between sources

- None with sources 001–016. This is a review flow in Claude Code, distinct from Research in the app (016), hooks/deny (011–012) and auto memory (013).
- The figures (11/21, and so on) come from the article’s experiment, with specific models and targets; they are not a guarantee on your repository. Findings need human review.

## Open items

- **Not yet tested in Claude Code.** To close it: in a test repository with a known invariant, ask for the agentic review (and, if it fits, the informal proof) and check that Claude tries to compile/run inputs and presents a verifiable PoC. The source remains `parcial`.
