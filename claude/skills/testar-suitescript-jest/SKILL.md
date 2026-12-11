---
name: testar-suitescript-jest
description: >
  Monta testes Jest offline para SuiteScript 2.x com
  @oracle/suitecloud-unit-testing e exige saída verde antes de declarar a
  conversão pronta.
when_to_use: >
  Ao converter ou alterar um script 2.x, ou quando o usuário pede testes
  unitários de SuiteScript.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "031"
  url: "https://github.com/oracle/netsuite-suitecloud-sdk/tree/master/packages/unit-testing"
  acesso: "2026-12-11"
---

# testar-suitescript-jest

Monta testes Jest offline para SuiteScript 2.x com o pacote oficial [`@oracle/suitecloud-unit-testing`](https://github.com/oracle/netsuite-suitecloud-sdk/tree/master/packages/unit-testing) (UPL-1.0). O código da Oracle não é copiado aqui; siga o README dela.

## Passos

1. Confirme a versão do Node: o README do unit-testing pede **Node 22 LTS**; o SuiteCloud CLI 4.x pede **Node 24 LTS**. Se o projeto usa o CLI, use 24 e rode os testes para conferir.
2. `npm install --save-dev @oracle/suitecloud-unit-testing jest` (devDependency).
3. Configure o `jest.config.js` conforme o README (preset/stubs do pacote) e mantenha os testes fora de `src/` publicado.
4. Para cada script convertido, escreva testes dos entry points com os stubs dos módulos `N/` (mock de `record`, `search`, `log`).
5. Rode `npx jest` e só diga "pronto" com a saída verde colada na resposta.

## Limites

- Stub não é a plataforma: governança, permissões e dados reais só aparecem no sandbox.
- Cobre só 2.x; arquivos 1.0 não têm stubs.
- Há stubs comunitários extras (`suitecloud-unit-testing-stubs`, ISC); avalie antes de usar.
