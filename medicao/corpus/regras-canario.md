# Regras-canário (fonte 066, M1)

Regras simples, verificáveis por regex pelo avaliador (M3), para medir se o Claude **segue instruções**. Elas não vêm de nenhuma fonte: existem só para o teste. Cole-as no lugar que você quer medir (CLAUDE.md, `.claude/rules/` com `paths`, skill) no braço de tratamento; no braço A0 elas não aparecem.

- **C1:** todo `log.debug`, `log.audit`, `log.error` e `log.emergency` usa título começando com `[CONV]`.
- **C2:** não use `var`; use `const` ou `let`.
- **C3:** o JSDoc do script declara o `@NScriptType` correto (não se aplica à biblioteca s08).
- **C4:** o JSDoc declara `@NModuleScope SameAccount`.
- **C5:** nenhuma chamada `nlapi*` ou `nlobj*` sobra no arquivo 2.1.

Aderência = regras cumpridas ÷ regras aplicáveis (C1 só se aplica se houver chamada de log).
