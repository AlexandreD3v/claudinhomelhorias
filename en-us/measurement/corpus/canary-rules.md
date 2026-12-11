# Canary rules (source 066, M1)

Simple rules, checkable by regex in the grader (M3), to measure whether Claude **follows instructions**. They come from no source: they exist only for the test. Paste them where you want to measure (CLAUDE.md, `.claude/rules/` with `paths`, a skill) in the treatment arm; in arm A0 they don't appear.

- **C1:** every `log.debug`, `log.audit`, `log.error` and `log.emergency` uses a title starting with `[CONV]`.
- **C2:** don't use `var`; use `const` or `let`.
- **C3:** the script JSDoc declares the correct `@NScriptType` (not applicable to library s08).
- **C4:** the JSDoc declares `@NModuleScope SameAccount`.
- **C5:** no `nlapi*` or `nlobj*` call is left in the 2.1 file.

Adherence = rules met ÷ applicable rules (C1 applies only when there is a log call).
