---
name: usar-typescript-lsp
description: >
  Guia do plugin oficial typescript-lsp: instalar o servidor de linguagem,
  ligar o plugin e conferir diagnósticos e navegação em .ts e .js.
when_to_use: >
  Quando o projeto é JavaScript ou TypeScript (inclusive SuiteScript) e o
  usuário quer menos erros de tipo e menos leitura de arquivo inteiro.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "065"
  url: "https://github.com/anthropics/claude-plugins-official/tree/main/plugins/typescript-lsp"
  acesso: "2026-12-11"
---

# usar-typescript-lsp

Fontes: [typescript-lsp](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/typescript-lsp) e [Code intelligence](https://code.claude.com/docs/en/plugins/code-intelligence).

## Instalar

```bash
npm install -g typescript-language-server typescript
```

Depois, em sessão de terminal: `/plugin install typescript-lsp@claude-plugins-official`.

## O que dá

Diagnósticos ao vivo, ir para a definição e achar referências em `.ts`, `.tsx`, `.js`, `.jsx`, `.mts`, `.cts`, `.mjs`, `.cjs`. O servidor inicia na primeira edição de um arquivo dessas extensões.

## Conferir

Peça ao Claude para introduzir um erro de tipo e corrigi-lo; o diagnóstico deve aparecer na conversa. Em sessões na nuvem, o servidor não inicia.

Com os tipos `@hitc/netsuite-types` (fonte 032), os diagnósticos cobrem as APIs SuiteScript 2.1.
