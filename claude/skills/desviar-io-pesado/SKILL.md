---
name: desviar-io-pesado
description: >
  Desvia I/O pesado do modelo principal: um hook bloqueia a leitura completa
  de arquivos grandes e redireciona a um subagente leitor (modelo haiku) que
  devolve um resumo; outro subagente gera boilerplate a partir de um arquivo
  de referência. Use ao ler arquivos com mais de 350 linhas, perguntar
  atravessando vários arquivos, ou gerar testes/config/stubs previsíveis.
  Não use para editar, depurar ou decidir arquitetura.
when_to_use: >
  O usuário quer economizar contexto/cota ao ler arquivos grandes ou gerar
  boilerplate previsível, ou um hook bloqueou uma leitura completa e pediu
  este fluxo.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "019"
  url: "https://github.com/spotify/portal-ai-plugins/tree/main/plugins/shunt"
  acesso: "2026-12-05"
---

# desviar-io-pesado

**Destino de instalação:** `usuario` (`~/.claude/skills/desviar-io-pesado/`). Os subagentes vão em `~/.claude/agents/`. Os hooks são de **projeto** (veja abaixo).

Skill deste repositório (fonte 019): adaptação, **sem Spotify Portal/AiKA e sem os hooks originais**, do padrão do plugin `shunt` do Spotify (Apache 2.0, repositório `spotify/portal-ai-plugins`). O padrão é: o modelo principal raciocina; um modelo mais barato faz I/O pesado e devolve um resumo. Esta versão usa subagentes do Claude Code com `model: haiku` (alias oficial).

## Quando não usar

- **Editar:** o resumo não traz números de linha confiáveis. Use a ferramenta Read com `offset` e `limit` no trecho exato, ou `head`/`tail` com janela.
- **Depurar, invariantes, concorrência:** o post de origem relata que o trabalhador perdeu um bug de thread-safety que o modelo principal viu na hora. Para bugs de lógica, use `encontrar-bugs-de-logica` (fonte 017).
- **Arquivo pequeno** (no máximo 350 linhas, ou o limiar configurado): o desvio não compensa.
- **Decisão de arquitetura:** fica com você, na conversa principal.

## O fluxo

1. Se os hooks do projeto estiverem instalados, um `Read` do arquivo inteiro (ou `cat`/`less`/`more`, ou `tail -n +1`) acima do limiar é bloqueado e o stderr pede este fluxo. Leitura pontual **passa**: `offset`/`limit`, `head`, `head -N`, `tail -n 20`.
2. Para perguntar ou resumir, invoque o subagente `leitor-barato` (espelho `cheap-reader`) com a pergunta e os caminhos. Ele lê o arquivo no contexto dele e devolve só o resumo. Não confie em número de linha ou valor exato sem conferir no trecho.
3. Para boilerplate (testes, config, stubs, docstrings) em que mais de 80% é previsível a partir de um arquivo de referência, invoque o subagente `gerador-boilerplate` (espelho `boilerplate-writer`) com a especificação, o arquivo de referência e o caminho de saída. Revise o que sair: a skill de origem pedia revisão cirúrgica dos ~5–20% que pedem julgamento.
4. Os hooks também rodam dentro de subagentes (doc oficial). Por isso eles deixam passar quando `agent_type` é `leitor-barato`, `cheap-reader`, `gerador-boilerplate` ou `boilerplate-writer`. Se você renomear o subagente, atualize a lista nos hooks.

## Custo (não é “90% da fatura”)

O `model: haiku` nos subagentes é o alias oficial documentado na referência de subagentes. O Haiku **ainda gasta cota do Claude Code** (fonte 001). O que se poupa é o contexto do modelo principal: o arquivo grande não entra na conversa. Os “90%” do post e do README de origem são a média de três cenários de **leitura em lote** no plugin original (trabalhador fora do Claude, via Portal/AiKA). Não repita esse número para esta adaptação, e não meça até testar na sua sessão (`/usage`, `/context`).

## Instalar

Skill e subagentes (usuario):

```bash
mkdir -p ~/.claude/skills ~/.claude/agents
cp -R "$REPO/claude/skills/desviar-io-pesado" ~/.claude/skills/
cp "$REPO/claude/agents/leitor-barato.md" "$REPO/claude/agents/gerador-boilerplate.md" ~/.claude/agents/
```

Hooks (projeto; requer `jq`). Copie os scripts, `chmod +x`, e **mescle** os dois blocos JSON no `.claude/settings.json` (não substitua o arquivo). Os blocos trazem `onFailure: "block"`: se o hook quebrar (jq ausente, por exemplo), a ferramenta é negada.

```bash
mkdir -p .claude/hooks
cp "$REPO/claude/hooks/bloquear-leitura-grande.sh" "$REPO/claude/hooks/bloquear-cat-grande.sh" .claude/hooks/
chmod +x .claude/hooks/bloquear-leitura-grande.sh .claude/hooks/bloquear-cat-grande.sh
```

Mescle [`bloco-bloquear-leitura-grande.json`](../../hooks/bloco-bloquear-leitura-grande.json) e [`bloco-bloquear-cat-grande.json`](../../hooks/bloco-bloquear-cat-grande.json). Confira com `/hooks`. Limiar opcional, no bloco `env` do settings: `DESVIAR_IO_MIN_LINHAS` (ou `OFFLOAD_IO_MIN_LINES`), padrão 350.

## Relação com outras fontes

- **001** (`usar-opusplan`): complementar — lá se estica a cota no planejamento; aqui se tira I/O pesado do contexto do modelo caro. O Haiku desta skill ainda entra na cota.
- **004** (`enxugar-contexto`): complementar — lá saem instruções da sessão; aqui sai o conteúdo de arquivo grande.
- **011** (hooks `PreToolUse`): o mesmo mecanismo, outro alvo. Os dois pedem `jq` e convivem se os blocos forem mesclados, não sobrescritos.
- **017** (`encontrar-bugs-de-logica`): o resumo do leitor não substitui revisão de invariante.
- **018** (`delegar-e-revisar`): outra delegação (implementar uma tarefa e revisar o diff). Aqui o alvo é I/O barato. A desconfiança no auto-relato da 018 vale para o resumo do leitor.

## Limites

- Os hooks em Bash não interpretam aspas; um caminho com espaço pode ser parseado errado. Prefira a ferramenta Read com `offset`/`limit`, ou o subagente.
- `head` com `-n` enorme ainda passa (é janela, mas pode ser o arquivo quase inteiro). Não use isso para contornar o hook.
- Sem os hooks, a skill ainda vale: peça explicitamente o subagente. Sem o subagente, o hook sozinho só bloqueia e não tem para onde desviar — instale os dois.
