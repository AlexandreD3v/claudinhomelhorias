# Fonte 034 — Validar o projeto SuiteCloud só sob demanda (skill com disable-model-invocation)

- **URL:** https://code.claude.com/docs/en/skills
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial de skills do Claude Code + release notes do SuiteCloud CLI 4.0.0
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Como o CLI 4.0 valida no servidor, um hook que rodasse `project:validate` a cada edição chamaria a conta toda hora. A doc de skills permite `disable-model-invocation: true`: a skill só roda quando você digita o comando. Fica uma skill curta que valida, resume o JSON e para em qualquer pedido de login.

## O que foi lido

- [Skills](https://code.claude.com/docs/en/skills): `disable-model-invocation: true` impede o Claude de chamar a skill sozinho.
- [Release notes](https://github.com/oracle/netsuite-suitecloud-sdk/releases): 4.0.0 remove a validação local; `--json`.

## Insights acionáveis

### Insight 1 — validar quando a pessoa pede

- **Ação:** instalar a skill e chamar `/validar-projeto-suitecloud` antes do PR
- **Quando importa:** projeto SDF com auth ID de sandbox
- **Tipo de artefato:** skill sob demanda
- **Destino de instalação:** usuario
- **Seção de origem:** Skills › frontmatter
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/validar-projeto-suitecloud/SKILL.md`](../claude/skills/validar-projeto-suitecloud/SKILL.md) (usuario; sob demanda)

## Conflitos

- **Hook automático × sob demanda:** um hook daria garantia (fonte 022), mas no CLI 4.0 cada validação usa a conta. Aqui vence o sob demanda; a garantia automática fica no CI (fonte 033).
- **Credencial real:** se o Claude pode rodar validate, usa credencial real do sandbox; por isso a skill confirma o auth ID antes.

## Pendências

Conferir na sua versão do CLI se `--server` ainda existe ou virou padrão; testar numa sessão.
