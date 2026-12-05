# Fonte 019 — shunt (desviar I/O pesado para um modelo mais barato)

- **URL:** https://github.com/spotify/portal-ai-plugins/tree/main/plugins/shunt
- **Acesso:** 2026-12-05 18:22 (America/Sao_Paulo)
- **Autor / site:** Plugin `shunt` (v0.2.0) no repositório `spotify/portal-ai-plugins` (Apache 2.0, autor Spotify), lido por `git clone --depth 1` no commit `aa252eb21df5bbf32b0beb45f84a2c03341ccad8` (23 de outubro de 2026, 04:08 America/Sao_Paulo). README, hooks, scripts, skills e licença. O print que chegou ao Alexandre era um **repost de Shubham Saboo**; o post original é de Dimitri Mazmanov (PM no Spotify), 3 de setembro de 2026, também republicado por Spotify for Backstage.
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O plugin original faz o Claude Code desviar I/O pesado (leitura de arquivo grande e geração de boilerplate) para modos AiKA no Spotify Portal, com um modelo barato (no post: Gemini Flash; no repositório o modelo não é fixado). Hooks `PreToolUse` bloqueiam leitura completa acima de 350 linhas e apontam para a skill `bulk-reader`; a skill `code-writer` não tem hook. O padrão — modelo principal raciocina, trabalhador barato faz I/O e devolve resumo — não depende do Portal. A decisão do Alexandre: **adaptar para Claude Code puro**, sem copiar os hooks originais e sem README de crédito do plugin.

## O que foi lido

- O diretório `plugins/shunt/`: README, `hooks/` (`check-file-size`, `check-bash-read`, `hooks.json`), `scripts/` (`bulk-read`, `code-write`, `lib/aika.sh`), skills `bulk-reader` e `code-writer`, evals/benchmarks e o `LICENSE` Apache 2.0 da raiz.
- A doc oficial de [subagentes](https://code.claude.com/docs/en/sub-agents) (campo `model`, alias `haiku`) e a de [hooks](https://code.claude.com/docs/en/hooks) (`agent_type` / `agent_id` quando o hook roda dentro de um subagente; `onFailure: "block"`).
- O texto público do post de Dimitri Mazmanov (e a republicação da Spotify for Backstage).

## Decisão do Alexandre

Adaptar o padrão para Claude Code puro. Não incluir o plugin original nem um README de crédito com os hooks originais: instalá-los sem Portal bloquearia a leitura grande e não teria para onde desviar.

## Insights acionáveis

### Insight 1 — Bloquear leitura completa de arquivo grande e desviar a um subagente mais barato

- **Ação:** instale os hooks de projeto `bloquear-leitura-grande` (`PreToolUse` em `Read`) e `bloquear-cat-grande` (`PreToolUse` em `Bash`), a skill `desviar-io-pesado` e os subagentes `leitor-barato` e `gerador-boilerplate` (`model: haiku`). O hook deixa passar leitura pontual (`offset`/`limit`, `head`, `head -N`, `tail -n 20`) e as leituras desses subagentes (`agent_type`). Não desvie edição, depuração nem arquivo pequeno.
- **Quando importa:** arquivos longos ou boilerplate previsível inchando o contexto do modelo principal.
- **Tipo de artefato:** skill, subagente e hook
- **Destino de instalação:** skill e subagentes em `usuario`; hooks em `projeto`
- **Seção de origem:** README do shunt (“How it works”, “Hooks”, “What doesn't get delegated”, “Benchmarks”), skills originais, e o post (limites: edição, raciocínio fundo, arquivo pequeno).
- **Conferido na doc oficial:** sim, para os recursos do Claude Code citados (hooks `PreToolUse` e `onFailure`, campo `agent_type`, alias `model: haiku`). O padrão em si é do plugin de origem, não da doc oficial. O Haiku ainda gasta cota do Claude Code (fonte 001): esta adaptação poupa o contexto do modelo principal, não reproduz a economia medida no Portal.

## Conflitos entre o post e o repositório (e atribuição)

- **Atribuição.** O print visto pelo Alexandre era um repost de Shubham Saboo. O post original é de Dimitri Mazmanov (3 de setembro de 2026).
- **“90%”.** O post fala em economia de tokens **em leituras em lote**. O README original detalha 82%, 94% e 94% em três cenários (média 90%) num monorepo Java de 162 mil linhas, com estimativa `chars/4`. O cenário de code-write não entra nessa média. Isso não é “o Claude Code ficou 90% mais barato no total”. Os fixtures do checkout são pequenos (o maior tem 602 linhas); os números da tabela não estão reproduzidos no clone.
- **Modelo.** O post cita Gemini Flash. O repositório não nomeia Gemini, Flash nem modelo algum; o modo AiKA usa o modelo da instância Portal. Nesta adaptação o trabalhador é o alias oficial `haiku`, que ainda conta na cota do Claude Code.
- **O que não funciona.** Post e README concordam: edição (resumo sem linha confiável), raciocínio fundo e arquivo pequeno. O post acrescenta que o trabalhador perdeu um bug de thread-safety; a skill de origem pede para conferir números de linha antes de editar.
- **Bug no hook original de Bash.** O README original dizia que flags de leitura pontual passavam; o script bloqueava `head -100 arquivo-grande`. Os hooks deste repositório corrigem isso: `head`/`tail` com janela passam; `tail -n +1` (da linha 1 até o fim) continua bloqueado se o arquivo é grande.

## Artefatos gerados

- `claude/skills/desviar-io-pesado/SKILL.md` — destino: `usuario`.
- Espelho en-US: `en-us/claude/skills/offload-heavy-io/SKILL.md` (`mirror-of: desviar-io-pesado`).
- `claude/agents/leitor-barato.md` e `claude/agents/gerador-boilerplate.md` — destino: `usuario` (`model: haiku`).
- Espelhos: `en-us/claude/agents/cheap-reader.md` e `en-us/claude/agents/boilerplate-writer.md`.
- Hooks (projeto, requerem `jq`): `claude/hooks/bloquear-leitura-grande.sh` + `bloco-bloquear-leitura-grande.json`; `claude/hooks/bloquear-cat-grande.sh` + `bloco-bloquear-cat-grande.json`.
- Espelhos: `en-us/claude/hooks/block-large-read.sh` + `block-large-read-block.json`; `block-bash-large-read.sh` + `block-bash-large-read-block.json`.

## Conflitos entre fontes

- **Fonte 001.** Complementar (esticar cota com `opusplan`). O Haiku desta fonte ainda entra na cota; não trate o desvio como economia automática de 90%.
- **Fonte 004.** Complementar (lá saem instruções; aqui sai o conteúdo de arquivo grande).
- **Fonte 011.** O mesmo `PreToolUse`, outro alvo. Convivem se os blocos JSON forem mesclados. Ambos pedem `jq`. Esta fonte acrescenta `onFailure: "block"` nos blocos.
- **Fonte 017.** O resumo do leitor não substitui revisão de invariante; o post admite um falso negativo do trabalhador em thread-safety.
- **Fonte 018.** Outra delegação (implementar e revisar o diff). A desconfiança no auto-relato vale para o resumo do leitor.

## Pendências

- **Teste no Claude Code ainda não feito** (não há Claude Code nesta sessão). Os hooks foram testados localmente com JSON de entrada simulado (leitura completa bloqueada; `offset`/`limit`, `head -100` e `tail -n 20` passam; `tail -n +1` e `cat` em arquivo grande bloqueiam; `agent_type` dos subagentes da fonte passa). Para fechar no Claude Code: instalar skill, subagentes e hooks num projeto de teste, pedir a leitura de um arquivo com mais de 350 linhas e conferir o desvio ao `leitor-barato`, depois um boilerplate com referência, e olhar `/usage` e `/context`. Permanece `parcial`.
