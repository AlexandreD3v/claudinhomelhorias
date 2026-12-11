# Fonte 036 — Memória de sessão determinística com hooks SessionStart e PreCompact

- **URL:** https://code.claude.com/docs/en/hooks
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial de hooks do Claude Code
- **Tema:** claude-code
- **Status:** parcial

## Resumo

As fontes 005 e 007 dependem de o Claude lembrar de ler o HANDOFF.md e de seguir as instruções de compactação do CLAUDE.md. A doc de hooks dá duas garantias: `SessionStart` com matcher `resume|compact` pode injetar texto via `additionalContext` (até 10.000 caracteres), e o stdout do `PreCompact` vira instrução do resumo. Dois hooks fazem isso.

## O que foi lido

- [Hooks](https://code.claude.com/docs/en/hooks): matchers de `SessionStart` (`startup`, `resume`, `clear`, `compact`, `fork`); JSON `hookSpecificOutput.additionalContext`, limite de 10.000 caracteres; `SessionStart` não bloqueia.
- Mesma página: `PreCompact` com exit 0 usa o stdout como instruções da compactação; exit 2 bloquearia (não usado).

## Insights acionáveis

### Insight 1 — reinjetar estado sem depender de lembrar

- **Ação:** instalar os dois hooks e manter um HANDOFF.md curto
- **Quando importa:** sessões longas, `/resume`, compactação
- **Tipo de artefato:** hooks + bloco de settings
- **Destino de instalação:** projeto
- **Seção de origem:** Hooks › SessionStart, PreCompact
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/hooks/reinjetar-handoff.sh`](../claude/hooks/reinjetar-handoff.sh), [`instrucoes-precompact.sh`](../claude/hooks/instrucoes-precompact.sh) + [`bloco-memoria-de-sessao.json`](../claude/hooks/bloco-memoria-de-sessao.json) (projeto; testados com JSON simulado)

## Conflitos

- **Evolução da 005/007:** a 005 (handoff) e a 007 (seção de compactação no CLAUDE.md) continuam valendo; os hooks garantem que o texto chega, mas não que o Claude obedece.
- **Arquivo inteiro × resumo:** o limite de 10.000 caracteres obriga um HANDOFF.md curto; o hook corta em 9.000.

## Pendências

Testar `/resume` e `/compact` numa sessão real e conferir que o contexto aparece.
