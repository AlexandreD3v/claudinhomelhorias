---
name: configurar-repo-grande
description: >
  Guia para configurar repositório grande ou monorepo: claudeMdExcludes,
  deny de Read para código gerado e vendorizado, worktree.sparsePaths e
  inteligência de código.
when_to_use: >
  Quando o repositório é grande ou monorepo, o Claude lê pacotes
  irrelevantes ou código gerado, ou os worktrees ficam pesados.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "049"
  url: "https://code.claude.com/docs/en/large-codebases"
  acesso: "2026-12-11"
---

# configurar-repo-grande

Fonte: [Large codebases](https://code.claude.com/docs/en/large-codebases).

| Problema | Ajuste |
| --- | --- |
| CLAUDE.md e regras de pacotes onde você não trabalha | `claudeMdExcludes` (qualquer escopo; arrays se somam) |
| Claude abre build, gerado ou vendorizado | `Read` em `permissions.deny` |
| Worktree com o repositório inteiro | `worktree.sparsePaths` |
| Varre arquivos para achar definição | plugin de inteligência de código (fonte 065) |

```json
{
  "claudeMdExcludes": ["**/packages/web/**"],
  "permissions": { "deny": ["Read(./**/dist/**/*)", "Read(./**/build/**/*)", "Read(./**/*.generated.*)", "Read(./**/vendor/**/*)"] },
  "worktree": { "sparsePaths": [".claude", "packages/api", "packages/shared"] }
}
```

- Caminho relativo em `Read(...)` ancora no diretório onde a sessão começou; se você inicia em subpastas, use `//` absoluto.
- `sparsePaths` vale para todos os worktrees da sessão: liste tudo que algum subagente precisa.
- CLAUDE.md por diretório carrega sob demanda; skills por pacote mantêm o resto fora do contexto.

Mescle no settings certo (projeto ou local); não substitua o arquivo.
