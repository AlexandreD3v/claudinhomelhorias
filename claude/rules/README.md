# Regras (`.claude/rules/`)

Arquivos Markdown cuja única chave de frontmatter lida pelo Claude Code é `paths`. Sem `paths`, a regra se comporta como instrução geral; com `paths`, ela só entra no contexto quando os arquivos em trabalho combinam com os globs.

**Instalação:** copie o `.md` para `.claude/rules/` (projeto) ou `~/.claude/rules/` (usuário).

**Exemplo mínimo válido:**

```markdown
---
paths:
  - "**/*.ts"
  - "**/*.tsx"
---

- Use 2 espaços de indentação nestes arquivos.
- Não exporte símbolos mortos; remova o código em vez de comentar em bloco.
```

Template: [`templates/regra.md`](../../templates/regra.md). Documentação: [How Claude remembers your project](https://code.claude.com/docs/en/memory) (seção de `.claude/rules/`).

Regras vindas de fontes externas:

- [`regras-suitescript-21.md`](regras-suitescript-21.md) — convenções SuiteScript 2.1 para os `.js`/`.ts` de `FileCabinet/SuiteScripts/` (ajuste os globs); conteúdo da fonte 021 (destino: `projeto`; fonte 022).
- [`governanca-suitescript.md`](governanca-suitescript.md) — governança (usage units) nos arquivos de `FileCabinet/SuiteScripts/` (destino: `projeto`; fonte 026).
- [`consultas-suitescript.md`](consultas-suitescript.md) — consultas paginadas (SuiteQL, `N/query`, `runPaged`) pelos limites oficiais (destino: `projeto`; fonte 040).
