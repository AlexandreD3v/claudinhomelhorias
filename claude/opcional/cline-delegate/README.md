# `cline-delegate` (original de amElnagdy), opcional

**Destino de instalação:** `projeto` (`.claude/skills/cline-delegate/`) ou `usuario` (`~/.claude/skills/cline-delegate/`). Opcional: só instale se você usa o Cline CLI como implementador.

Cópia **sem alterações** da skill `cline-delegate` do repositório [`amElnagdy/delegate-skills`](https://github.com/amElnagdy/delegate-skills/tree/master/skills/cline-delegate) (licença **MIT**, copyright 2026 Ahmed Mohammed (amElnagdy); o texto está em [`LICENSE`](LICENSE)). Conferida em 2026-12-04, no commit `70b879e291da96ec10feb1840aafdc214c45609c` do repositório de origem (a skill declara `version: 0.5.0`). Fonte 018: [`fontes/018-typingmind-cline-delegate.md`](../../../fontes/018-typingmind-cline-delegate.md). Página de vitrine: https://www.typingmind.com/skills/amelnagdy-cline-delegate.

Os arquivos aqui são os originais, em inglês: `SKILL.md`, `references/` e `scripts/relay.mjs` (modo 644, como no original). Estando em `claude/opcional/`, **o Claude Code não os carrega como skill** até você copiar. Este `README.md` é deste repositório, não do original.

## Instalar

Do checkout deste repositório (`$REPO`), copie os arquivos da skill, sem este README:

```bash
mkdir -p .claude/skills/cline-delegate
cp -R "$REPO/claude/opcional/cline-delegate/SKILL.md" "$REPO/claude/opcional/cline-delegate/references" "$REPO/claude/opcional/cline-delegate/scripts" "$REPO/claude/opcional/cline-delegate/LICENSE" .claude/skills/cline-delegate/
```

Para o usuário, troque `.claude/skills/` por `~/.claude/skills/`. Mantenha o `LICENSE` junto.

## Pré-requisitos (do `SKILL.md` original)

- `cline` instalado e autenticado: `cline auth` (login interativo), ou `ANTHROPIC_API_KEY` / URL base compatível com OpenAI. `cline --version` precisa funcionar.
- Node 18+ e git; trabalhar no repositório git alvo (ou `--cd` apontando para ele).
- **Chave de API e custo próprios.** O Cline roda com a sua conta de provedor, e o orquestrador (o Claude Code) segue gastando a cota dele: na prática são dois agentes gastando ao mesmo tempo (conclusão deste repositório; a skill não fala em custo).

## Avisos de segurança (do original)

- **`--auto-approve` vem ligado por padrão no modo act** (o relay passa `--auto-approve true`). Comandos rodam como o seu usuário; um brief malformado ou malicioso continua perigoso no modo act.
- **`--plan` é a forma de rodar só em leitura**: o relay força `--auto-approve false` e rejeita `--plan --auto-approve true`. A skill recomenda plano primeiro para qualquer coisa arriscada, revisar o plano e só então despachar em modo act.
- O relay **não configura sandbox**: ele deixa isso ao ambiente do CLI (`--data-dir` / `CLINE_SANDBOX`). Para leitura garantida, use `--plan`.
- O relay grava os artefatos (`brief.txt`, `events.jsonl`, `result.json`…) na pasta temporária do sistema; o brief fica preservado. Não ponha segredos no brief.
- O relay nunca comita; o orquestrador revisa e comita.
- A opção `--lane` precisa da skill `delegate-setup` do mesmo repositório de origem, que **não** está nesta cópia; sem ela `--lane` falha. O fluxo básico (`--brief`, `--cd`, `--plan`) não usa `--lane`.

## Relação com a skill adaptada

[`delegar-e-revisar`](../../skills/delegar-e-revisar/SKILL.md) adapta o padrão (brief, delegação, não confiar no auto-relato, revisar e comitar você mesmo, filas em sequência) para subagentes e worktrees do Claude Code, sem Cline.
