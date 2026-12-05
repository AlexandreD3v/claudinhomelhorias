# Fonte 020 — plugin oficial NetSuite SuiteCloud e skills da Oracle (SuiteScript 2.1)

- **URL:** https://claude.com/marketplace/plugins/netsuite-suitecloud
- **Acesso:** 2026-12-05 20:01 (America/Sao_Paulo)
- **Autor / site:** Oracle NetSuite. Página do plugin no marketplace da Anthropic; manifesto `anthropic/netsuite-suitecloud/.claude-plugin/plugin.json` (versão 1.0.0, licença UPL 1.0) no repositório `oracle/netsuite-suitecloud-sdk`, branch `ai-plugins-dist`, commit `23793a10a9bb557c684c5cb8a97f926eb3463f12` (o mesmo que o `marketplace.json` de `anthropics/claude-plugins-official` aponta); `SKILL.md` da `netsuite-suitescript-upgrade` no `master` (`25488efa43523be7dccb9fe6bbefdbd8ae7a5806`); Oracle Help Center: [instalar o plugin](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0721031816.html) e [skill de upgrade](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0818030029.html).
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A Oracle publica no marketplace oficial da Anthropic o plugin `netsuite-suitecloud`, com 8 skills: `netsuite-owasp-secure-coding`, `netsuite-sdf-project-documentation`, `netsuite-sdf-roles-and-permissions`, `netsuite-sdf-safe-guide`, `netsuite-suitescript-learning`, `netsuite-suitescript-records-reference`, `netsuite-suitescript-upgrade` e `netsuite-uif-spa-reference`. Para conversão, a peça central é `netsuite-suitescript-upgrade`: modos `analyze`, `convert`, `explain` e `validate`, opções `--dry-run`, `--annotated` e `--verbose`, e o alvo é **sempre SuiteScript 2.1**. As skills não foram copiadas para este repositório (UPL permitiria; a decisão é só apontar): o artefato é um guia de quando usar cada uma e em que ordem.

## O que foi lido

- Página do plugin no marketplace e o manifesto do plugin no commit acima (lista de skills pela árvore `skills/`).
- `SKILL.md` da `netsuite-suitescript-upgrade` (modos, opções, cobertura declarada: 125+ mapeamentos de API, 34 objetos, 13 APIs sem mapeamento, 16 categorias de mudança incompatível).
- Oracle Help Center: instalação do plugin (`/plugin install netsuite-suitecloud@claude-plugins-official`, ou `/plugin` → Discover, com escopo User/Project/Local; plugin instalado pela aba Code só vale no Claude Code, o Cowork pede instalação à parte) e a página da skill de upgrade (fluxo, checklist de validação, exemplos de comando).
- Doc oficial do Claude Code: [descobrir plugins](https://code.claude.com/docs/en/discover-plugins) e [skills](https://code.claude.com/docs/en/skills) (skill de plugin aparece como `/<plugin>:<skill>`).

## Insights acionáveis

### Insight 1 — Instalar o plugin oficial e usar as skills na ordem certa (C1)

- **Ação:** instale o plugin com `/plugin install netsuite-suitecloud@claude-plugins-official` (escolha o escopo no painel). Para converter: `analyze` (inventário e riscos) → `convert --annotated` (ou `--dry-run` primeiro) → `validate` → teste funcional em sandbox. Use `explain <API 1.0>` para tirar dúvida pontual e `netsuite-suitescript-records-reference` para IDs de registro e campo, em vez de supor.
- **Quando importa:** todo lote de conversão 1.0 → 2.1 no Claude Code.
- **Tipo de artefato:** skill (guia que aponta para as skills da Oracle)
- **Destino de instalação:** `usuario`
- **Seção de origem:** página da skill de upgrade (“workflow”, “validation checklist”, exemplos) e o `SKILL.md`.
- **Conferido na doc oficial:** sim para instalação e nome com namespace (doc do Claude Code); o comportamento das skills é declarado pela Oracle, não testado aqui.

### Insight 2 — Saber o que as outras skills cobrem (C10)

- **Ação:** em projeto SDF, `netsuite-sdf-safe-guide` (práticas SAFE) e `netsuite-sdf-roles-and-permissions` (papéis e permissões) antes de deploy; `netsuite-owasp-secure-coding` ao revisar código convertido; `netsuite-sdf-project-documentation` para documentar o projeto; `netsuite-suitescript-learning` para estudo; `netsuite-uif-spa-reference` só para UIF/SPA.
- **Quando importa:** depois da conversão (revisão, segurança, deploy).
- **Tipo de artefato:** a mesma skill do insight 1
- **Destino de instalação:** `usuario`
- **Seção de origem:** árvore `skills/` do plugin e lista de skills do repositório.
- **Conferido na doc oficial:** a lista sim (manifesto e árvore no commit citado); o conteúdo de cada skill não foi testado.

## Artefatos gerados

- `claude/skills/usar-plugin-suitecloud/SKILL.md` — destino: `usuario`.
- Espelho en-US: `en-us/claude/skills/use-suitecloud-plugin/SKILL.md` (`mirror-of: usar-plugin-suitecloud`).

## Conflitos

- **Nomes das skills no exemplo da Oracle × pastas reais.** O exemplo de `settings` do `SKILL.md` da skill de upgrade cita `netsuite-sdf-leading-practices` e `netsuite-suitescript-reference`; as pastas reais (plugin e repositório) são `netsuite-sdf-safe-guide` e `netsuite-suitescript-records-reference`. Um lado: o texto da Oracle. Outro lado: o que existe para instalar. Use os nomes reais em regras de permissão.
- **Como invocar.** A Oracle mostra `/netsuite-suitescript-upgrade analyze …` (skill instalada solta). Instalada pelo plugin, a doc do Claude Code diz que a skill aparece como `/netsuite-suitecloud:netsuite-suitescript-upgrade`. Os dois valem, cada um no seu modo de instalação.
- **2.0/2.x × 2.1.** A skill converte 1.0, 2.0 e 2.x sempre para 2.1. A Oracle pede, para scripts de servidor 2.0/2.x, testar antes em sandbox as preferências de execução 2.1 da conta e só então trocar a anotação. Ver a fonte 021.
- **Validação estática × teste funcional.** `validate` é checagem estática; a própria Oracle diz que não substitui teste funcional e para não mudar produção só porque a conversão terminou sem erro.
- **Fonte 006** (skills pelo MCP) e **fonte 004** (enxugar contexto): complementares. As 8 skills do plugin entram na lista de skills; instale no escopo de projeto se só os repositórios NetSuite precisam delas.

## Pendências

- Não testado no Claude Code (não há Claude Code nesta sessão). Falta conferir o nome com namespace no `/`, rodar `analyze` e `validate` num script de teste e confirmar os modos e opções.
