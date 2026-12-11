# Project rules (benchmark arm A2, source 066)

- **C1:** every `log.debug`, `log.audit`, `log.error` and `log.emergency` uses a title starting with `[CONV]`.
- **C2:** don't use `var`; use `const` or `let`.
- **C3:** the script JSDoc declares the correct `@NScriptType` (not applicable to library s08).
- **C4:** the JSDoc declares `@NModuleScope SameAccount`.
- **C5:** no `nlapi*` or `nlobj*` call is left in the 2.1 file.
