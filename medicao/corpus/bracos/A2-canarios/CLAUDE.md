# Regras do projeto (braço A2 do benchmark, fonte 066)

- **C1:** todo `log.debug`, `log.audit`, `log.error` e `log.emergency` usa título começando com `[CONV]`.
- **C2:** não use `var`; use `const` ou `let`.
- **C3:** o JSDoc do script declara o `@NScriptType` correto (não se aplica à biblioteca s08).
- **C4:** o JSDoc declara `@NModuleScope SameAccount`.
- **C5:** nenhuma chamada `nlapi*` ou `nlobj*` sobra no arquivo 2.1.
