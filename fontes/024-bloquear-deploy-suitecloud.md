# Fonte 024 — Bloquear deploy, upload e setup de conta do SuiteCloud no Claude Code

- **URL:** https://seamset.com/guides/ai-suitescript-development
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Seamset (guia comunitário) + documentação oficial de hooks do Claude Code
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O guia da Seamset recomenda que o agente nunca faça deploy nem configure conta: isso é trabalho de uma pessoa. Aqui isso vira um hook `PreToolUse` em `Bash` (padrão da fonte 011) que sai 2 em `project:deploy` sem `--dryrun`, `file:upload` e `account:setup`, mais regras `deny` para upload e setup. O próprio guia admite que casar texto de comando é frágil.

## O que foi lido

- Guia [https://seamset.com/guides/ai-suitescript-development](https://seamset.com/guides/ai-suitescript-development) (comunitário): seção sobre limitar o que o agente executa no SuiteCloud CLI.
- [Hooks](https://code.claude.com/docs/en/hooks): `PreToolUse`, exit 2 bloqueia e mostra o stderr ao Claude.
- Doc de permissões: sintaxe `Bash(comando *)`; deny vence allow.

## Insights acionáveis

### Insight 1 — deploy e setup ficam com uma pessoa

- **Ação:** instalar o hook e o bloco no projeto SuiteCloud
- **Quando importa:** sempre que o Claude Code roda num projeto com `suitecloud` autenticado
- **Tipo de artefato:** hook + bloco de settings
- **Destino de instalação:** projeto
- **Seção de origem:** Seamset (guia); doc de hooks
- **Conferido na doc oficial:** sim, a semântica de exit 2 e de deny; os comandos bloqueados são escolha da fonte comunitária

## Artefatos gerados

- [`claude/hooks/bloquear-deploy-suitecloud.sh`](../claude/hooks/bloquear-deploy-suitecloud.sh) + [`bloco-bloquear-deploy-suitecloud.json`](../claude/hooks/bloco-bloquear-deploy-suitecloud.json) (projeto; testado com JSON simulado)

## Conflitos

- **Hook × deny:** um `deny` em `Bash(suitecloud project:deploy *)` bloquearia também `--dryrun` (deny vence allow). Por isso o deploy fica só no hook, que libera `--dryrun`; upload e setup ficam no hook e no deny.
- **Proteção real × casamento de texto:** a fonte admite que `sh -c`, caminho completo ou um script que o agente escreve escapam. A Oracle recomenda não dar credencial de produção ao agente; o hook é uma camada, não a garantia.

## Pendências

Testar numa sessão real com `suitecloud` instalado. Conferir se `npm run deploy` (script do package.json) precisa de regra própria no seu projeto.
