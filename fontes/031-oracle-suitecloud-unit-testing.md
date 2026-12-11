# Fonte 031 — Testes unitários Jest para SuiteScript 2.x com o pacote oficial da Oracle

- **URL:** https://github.com/oracle/netsuite-suitecloud-sdk/tree/master/packages/unit-testing
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Oracle (netsuite-suitecloud-sdk, pacote unit-testing, UPL) + Mokuhub (comunitário)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O pacote oficial `@oracle/suitecloud-unit-testing` (1.9.1, UPL-1.0) traz stubs dos módulos 2.x para rodar Jest sem conta NetSuite. Isso dá ao Claude um teste executável para provar a conversão. A skill aponta para o README (licença UPL: não copiado) e registra o conflito de versão do Node.

## O que foi lido

- [README do unit-testing](https://github.com/oracle/netsuite-suitecloud-sdk/tree/master/packages/unit-testing): `npm install --save-dev @oracle/suitecloud-unit-testing jest`, Jest, stubs 2.x, Node 22 LTS.
- [Release notes do CLI](https://github.com/oracle/netsuite-suitecloud-sdk/releases): 4.0.0 exige Node 24 LTS.
- [Mokuhub](https://mokuhub.com/blog/suitecloud-cli-4-validation-ci-cd) (comunitário): testes offline no CI.

## Insights acionáveis

### Insight 1 — teste executável antes de dizer pronto

- **Ação:** montar Jest + stubs e exigir saída verde
- **Quando importa:** toda conversão para 2.1
- **Tipo de artefato:** skill
- **Destino de instalação:** usuario
- **Seção de origem:** README do pacote
- **Conferido na doc oficial:** sim (README oficial da Oracle)

## Artefatos gerados

- [`claude/skills/testar-suitescript-jest/SKILL.md`](../claude/skills/testar-suitescript-jest/SKILL.md) (usuario)

## Conflitos

- **Node 22 × Node 24:** o README do unit-testing pede Node 22 LTS; o SuiteCloud CLI 4.0.0 pede Node 24 LTS. Duas páginas da Oracle divergem; se usa o CLI, prefira 24 e confirme que os testes rodam.
- **Stub × plataforma:** stub não reproduz governança nem dados; teste no sandbox continua necessário.

## Pendências

Rodar a skill num projeto real e confirmar se Jest + stubs funcionam em Node 24.
