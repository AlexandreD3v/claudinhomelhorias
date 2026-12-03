---
name: hunt-logic-bugs
description: >
  Hunts logic bugs in Claude Code with the two simple techniques from
  Anthropic's research article: agentic review (source plus compile/run test
  inputs, findings with a PoC) and an informal natural-language correctness
  proof. Use when reviewing invariants, type safety, trust checks, or a
  flow that can look right on paper and be wrong in execution. Not a reason
  to start with specialized fuzzing.
when_to_use: >
  The user wants a review for logic bugs (not only crashes or memory issues),
  an informal proof of an invariant, or asks whether to start with
  LLM-driven fuzzing or symbolic execution.
argument-hint: ""
metadata:
  destination: user
  source: "017"
  url: "https://www.anthropic.com/research/finding-logic-bugs"
  accessed: "2026-12-03"
  mirror-of: encontrar-bugs-de-logica
---

# hunt-logic-bugs

**Install destination:** `user` (`~/.claude/skills/hunt-logic-bugs/`).

Skill from this repository (source 017), based on the article [Finding logic bugs without general-purpose bug oracles](https://www.anthropic.com/research/finding-logic-bugs) (Anthropic, December 2, 2026). There is no built-in Claude Code command by this name: you describe the task in the session.

## What a logic bug is (in the article's sense)

Behavior in conflict with the implicit rules that govern how the program should work (its invariants). It usually **does not** cause a crash or an invalid memory access, so sanitizers and general-purpose oracles are not enough. What counts as “wrong” depends on the program's context.

## Where to start

The article compares four approaches and recommends **starting simple**, on your own code, before specialized tooling:

1. **Agentic review in Claude Code** (the standard harness).
2. An **informal correctness proof** in natural language.

On the set of 21 historical bugs, agentic review rediscovered 11 with no hints; LLM oracles for fuzzing and symbolic execution rediscovered none in the same blind setting. When the complex techniques “succeeded” with invariants provided, it was the LLM spotting the bug during source review, not the fuzzer or the solver. Do not start with those pipelines.

The figures come from the article’s experiment (specific models and targets), not a guarantee on your repository.

## Agentic review

In Claude Code, with the repository open:

- Ask it to identify **logic bugs** (invariant violations), not only memory-safety issues or crashes.
- Give the agent source access and the ability to **compile and run test inputs**.
- Ask that each finding come with a **concrete input** that triggers the incorrect behavior (a PoC), so you can check it.

If you already know invariants or properties the code should uphold, put them in the task. In the experiment, with the invariant provided, testing the hypothesis was the easy part (20–21 of 21); the hard part is the model forming the hypothesis from the source alone. More capable models did better at that; the article itself says even recent ones still benefit from human help generating useful invariants.

## Informal correctness proof

Ask for a natural-language proof — theorems, definitions, assumptions, lemmas — of an invariant or property of the target. Example from the article: “proving that safe Rust is type-safe”.

The proof **need not** be formally correct or error-free. It is a tool for the agent to surface bugs. Each claim the proof depends on that cannot be discharged from the code should become a **concrete input** (PoC) for you to check.

In the article this technique performed similarly to agentic review and was the one used for the Rust compiler and eBPF verifier findings.

## Limits

- Findings need **human review** (reproduce the PoC, check that the invariant actually holds).
- This is not a sanitizer or an automatic oracle.
- The article does not publish a canonical prompt; do not invent an “official command”.
- Do not use this skill to build exploits against other people's software; the article recommends the flow to **defenders, on their own codebases**.
