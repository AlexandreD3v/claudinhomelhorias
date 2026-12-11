# Fonte 033 — CI no GitHub Actions para SuiteCloud com autenticação máquina-a-máquina

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_94164947835.html
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Oracle NetSuite Help Center (M2M) + release notes do SuiteCloud SDK + Mokuhub (comunitário)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A Oracle documenta autenticação M2M para CI (`SUITECLOUD_CI`, `SUITECLOUD_CI_PASSKEY`, `credentials_ci.p12`, `defaultAuthId`). O CLI 4.0 passou a validar no servidor. A skill explica o fluxo e traz um modelo de workflow com Jest, ESLint, validate e deploy `--dryrun`, só contra sandbox.

## O que foi lido

- [M2M para CI/CD](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_94164947835.html): variáveis, `account:setup:ci` local, `.p12` na home, `defaultAuthId`.
- [Release notes](https://github.com/oracle/netsuite-suitecloud-sdk/releases): 4.0.0 remove a validação local, Node 24, `--json`.
- [Mokuhub](https://mokuhub.com/blog/suitecloud-cli-4-validation-ci-cd) (comunitário): exemplo de pipeline.

## Insights acionáveis

### Insight 1 — CI com prova automática

- **Ação:** copiar o modelo para `.github/workflows/` e configurar os secrets do sandbox
- **Quando importa:** repositório SDF com PRs
- **Tipo de artefato:** skill + modelo de workflow
- **Destino de instalação:** usuario (skill); projeto (workflow)
- **Seção de origem:** Oracle M2M; release notes 4.0.0
- **Conferido na doc oficial:** sim; o modelo em si não foi executado

## Artefatos gerados

- [`claude/skills/ci-suitecloud-github/SKILL.md`](../claude/skills/ci-suitecloud-github/SKILL.md) + [`modelo-workflow.yml`](../claude/skills/ci-suitecloud-github/modelo-workflow.yml) (usuario; workflow vai no projeto)

## Conflitos

- **Pasta do `.p12`:** a página da Oracle escreve `~/.suitecloud-sdk/` no passo local e `~/.suitecoud-sdk/` (sem o "l") no passo do CI. Parece erro de digitação; o modelo usa `~/.suitecloud-sdk/`. Confirme no runner.
- **Validação local × servidor:** guias antigos rodam `project:validate` offline; no CLI 4.0 isso usa a conta.
- **Node 22 × 24:** ver fonte 031.

## Pendências

Rodar o workflow num repositório de teste com sandbox; conferir a pasta do `.p12` e a necessidade de aceitar licença no CI.
