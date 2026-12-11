---
name: usar-goal
description: >
  Ajuda a escrever uma condição de /goal verificável pela saída do Claude,
  com cláusula de parada, e explica quando preferir um hook Stop.
when_to_use: >
  Quando o usuário quer que o Claude continue sozinho até um critério, ou
  pergunta sobre /goal.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "046"
  url: "https://code.claude.com/docs/en/goal"
  acesso: "2026-12-11"
---

# usar-goal

Fonte: [/goal](https://code.claude.com/docs/en/goal).

## Como funciona

`/goal <condição>` começa um turno na hora. Depois de cada turno, um modelo confere a condição contra **o que o Claude mostrou na conversa**; ele não roda comandos nem lê arquivos. O goal some quando a condição vale, quando o avaliador a julga impossível, ou num erro que você precisa corrigir. `/goal clear` remove antes.

## Escrevendo a condição

1. Algo que a saída do Claude prova: "os testes em `test/auth` passam e a saída do `npx jest` está colada".
2. Uma cláusula de parada: "ou pare após 15 turnos" / "ou pare se o mesmo erro aparecer 3 vezes".
3. Escopo explícito: pasta, módulo, lista de arquivos.

## /goal × hook Stop

`/goal` vale só na sessão. Para uma regra que vale sempre (ex.: nunca parar com teste vermelho), use um hook `Stop` no settings.

## Custos

Cada turno extra consome cota. Em sessão não interativa: `claude -p "/goal …"`.
