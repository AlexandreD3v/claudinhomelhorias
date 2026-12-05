# Fonte 022 — steering oficial do Claude Code: instrução × hook (aplicado a SuiteScript 2.1)

- **URL:** https://code.claude.com/docs/en/best-practices
- **Acesso:** 2026-12-05 20:01 (America/Sao_Paulo)
- **Autor / site:** Anthropic. Doc oficial do Claude Code: [best practices](https://code.claude.com/docs/en/best-practices), [memória e regras](https://code.claude.com/docs/en/memory), [hooks](https://code.claude.com/docs/en/hooks), [estilos de saída](https://code.claude.com/docs/en/output-styles), [pasta .claude](https://code.claude.com/docs/en/claude-directory); artigo [Steering Claude Code: skills, hooks, rules, subagents and more](https://claude.com/resources/articles/steering-claude-code-skills-hooks-rules-subagents-and-more).
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A Anthropic separa o que é **instrução** (CLAUDE.md, regras em `.claude/rules/`, skills, estilo de saída: contexto que o Claude tende a seguir) do que é **garantia** (hook: roda sempre, e com `onFailure: "block"` bloqueia a ação se o próprio hook falhar). A best practices diz que, se você continua reforçando uma linha do CLAUDE.md, ela pertence a um hook. Regras com `paths` só carregam quando o Claude mexe num arquivo que combina; CLAUDE.md deve ficar abaixo de ~200 linhas; um estilo de saída personalizado tira as instruções de código padrão, a menos que tenha `keep-coding-instructions: true`. Aplicado à conversão para SuiteScript 2.1: o que não pode falhar (nenhum `nlapi*` num arquivo 2.1) vai para um hook; as convenções 2.1 vão para uma regra por caminho; o resto, para um trecho curto de CLAUDE.md e um estilo de relatório.

## O que foi lido

- As páginas acima: carga do CLAUDE.md e de `@` imports (carregam junto, até 4 saltos), regras com `paths`, auto memory (200 linhas / 25 KB), entrada do hook (`tool_name`, `tool_input`), saída 2 bloqueia, campo `onFailure`, frontmatter do estilo de saída (`name`, `description`, `keep-coding-instructions`).

## Insights acionáveis

### Insight 1 — Hook que bloqueia `nlapi*`/`nlobj*` num arquivo 2.1 (C3)

- **Ação:** instale o hook de projeto `bloquear-nlapi-em-21` (`PreToolUse` em `Write|Edit`, só `.js`/`.ts`). Ele bloqueia quando o arquivo resultante declara `@NApiVersion 2.1` e ainda tem chamada 1.0; deixa passar o 1.0 intocado e o 2.1 limpo. Consequência: troque a anotação para 2.1 **por último**.
- **Quando importa:** sessões de conversão em que o Claude “esquece” uma chamada 1.0.
- **Tipo de artefato:** hook
- **Destino de instalação:** `projeto`
- **Seção de origem:** best practices (determinístico × não determinístico) e hooks (`PreToolUse`, saída 2, `onFailure`).
- **Conferido na doc oficial:** sim para o mecanismo. Script testado localmente com JSON simulado (abaixo); não testado dentro do Claude Code.

### Insight 2 — Regra por caminho com as convenções 2.1 (C4)

- **Ação:** `.claude/rules/regras-suitescript-21.md` com `paths` nos `.js` de `FileCabinet/SuiteScripts/` (ajuste ao seu layout). Só carrega quando o Claude lê ou edita um desses arquivos.
- **Tipo de artefato:** regra
- **Destino de instalação:** `projeto`
- **Conferido na doc oficial:** sim (memory, “path-specific rules”). O conteúdo da regra vem da fonte 021.

### Insight 3 — Onde persistir cada instrução (C5)

- **Ação:** skill `onde-persistir-instrucoes`: decide entre CLAUDE.md, regra com `paths`, skill, hook, estilo de saída, auto memory e HANDOFF.md, com exemplos de SuiteScript.
- **Tipo de artefato:** skill
- **Destino de instalação:** `usuario`
- **Conferido na doc oficial:** sim (memory, best practices, output styles).

### Insight 4 — Trecho curto de CLAUDE.md para projetos de conversão (C7)

- **Ação:** trecho com o essencial (alvo 2.1, ordem do processo, onde está o mapa, o que nunca fazer), abaixo de 200 linhas, apontando para a regra e o hook em vez de repetir.
- **Tipo de artefato:** snippet
- **Destino de instalação:** `projeto`
- **Conferido na doc oficial:** sim (tamanho e papel do CLAUDE.md).

### Insight 5 — Estilo de saída para relatório de conversão (C8)

- **Ação:** estilo `relatorio-conversao-ss21` com `keep-coding-instructions: true`: cada resposta de conversão termina com APIs trocadas, sem mapeamento, riscos e o que testar em sandbox.
- **Tipo de artefato:** estilo de saída
- **Destino de instalação:** `usuario`
- **Conferido na doc oficial:** sim (output styles). É instrução, não garantia.

## Artefatos gerados

- Hook (projeto, requer `jq`): `claude/hooks/bloquear-nlapi-em-21.sh` (modo 100755) + `claude/hooks/bloco-bloquear-nlapi-em-21.json`. Espelhos: `en-us/claude/hooks/block-nlapi-in-21.sh` + `block-nlapi-in-21-block.json`.
- Regra (projeto): `claude/rules/regras-suitescript-21.md`. Espelho: `en-us/claude/rules/suitescript-21-rules.md`.
- Skill (usuario): `claude/skills/onde-persistir-instrucoes/SKILL.md`. Espelho: `en-us/claude/skills/where-to-persist-instructions/SKILL.md`.
- Snippet (projeto): `claude/snippets/claude-md-conversao-suitescript.md`. Espelho: `en-us/claude/snippets/claude-md-suitescript-conversion.md`.
- Estilo de saída (usuario): `claude/output-styles/relatorio-conversao-ss21.md`. Espelho: `en-us/claude/output-styles/ss21-conversion-report.md`.

## Teste local do hook (JSON simulado)

Feito nesta sessão com os dois scripts (pt-BR e en-US), mesmos resultados: `Write` 2.1 com `nlapiGetFieldValue` → saída 2; `Write` 2.1 limpo → 0; `Write` 1.0 com `nlapiLoadRecord` → 0; `Edit` num arquivo 1.0 → 0; `Edit` que troca `@NApiVersion 2.0` por `2.1` com `nlapi*` restante → 2; `Edit` que remove o último `nlapi*` de um arquivo 2.1 → 0; `.md` com 2.1 e `nlapi` → 0; `@NApiVersion 2.x` com `nlapi` → 0 (fora do escopo do hook).

## Conflitos

- **Instrução × garantia.** CLAUDE.md, regra, skill e estilo são seguidos na maior parte das vezes, não sempre; só o hook garante. Um lado (Anthropic): mova para hook o que você vive reforçando. Outro lado: hook só pega o que dá para checar por texto; não sabe se a lógica convertida está certa.
- **Limites do hook.** Comentário com `nlapi…` num arquivo 2.1 também bloqueia (falso positivo). `2.0`/`2.x` com `nlapi` passa. Para `Edit`, o resultado é aproximado (arquivo sem o `old_string` + `new_string`).
- **Fonte 004.** `@` import no CLAUDE.md não poupa contexto (carrega junto); a regra com `paths` sim, porque só carrega por caminho.
- **Fonte 011.** O mesmo padrão (`jq`, saída 2, `onFailure: "block"`) com outro alvo; os blocos se mesclam no `PreToolUse`.
- **Fonte 013.** Auto memory não substitui regra nem hook: o Claude decide o que anotar, e só as primeiras 200 linhas / 25 KB carregam.

## Pendências

- Nada testado dentro do Claude Code: carga da regra por caminho, bloqueio pelo hook numa sessão real, estilo ativo no `/config`.
