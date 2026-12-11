# Fonte 059 — Agent view: um painel para sessões em segundo plano

- **URL:** https://code.claude.com/docs/en/agent-view
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (Agent view)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

`claude agents` abre uma tela com todas as sessões em segundo plano: rodando, esperando você, concluídas. `/bg` (ou `/background`) manda a sessão atual para lá; `←` num prompt vazio faz o mesmo e abre o painel; `/fork` copia a conversa para uma nova sessão em segundo plano enquanto você continua. Está em research preview. Não li requisito de versão ou plano. **Leitura parcial** da fonte.

## O que foi lido

- [Agent view](https://code.claude.com/docs/en/agent-view): `claude agents`, anexar com `Enter`/`→`, soltar com `←`, `/bg`, `/fork`, research preview, atalhos com versões mínimas.

## Insights acionáveis

### Insight 1 — Agent view: um painel para sessões em segundo plano

- **Ação:** usar para acompanhar várias sessões sem rolar transcritos
- **Quando importa:** mais de uma tarefa longa ao mesmo tempo
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Agent view
- **Conferido na doc oficial:** parcial: requisito de versão/plano não lido

## Artefatos gerados

- [`claude/skills/usar-agent-view/SKILL.md`](../claude/skills/usar-agent-view/SKILL.md) (usuario)

## Conflitos

- **Paralelo × cota:** várias sessões em paralelo multiplicam o gasto.
- **Research preview:** interface e atalhos podem mudar.
- **`/fork` sem agent view:** com o agent view desligado, `/fork` vira um subagente bifurcado, não uma sessão.

## Pendências

Ler o requisito de versão e plano do agent view antes de recomendar.
