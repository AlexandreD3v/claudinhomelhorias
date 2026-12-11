# Fonte 046 — /goal: condição de conclusão que mantém o Claude trabalhando

- **URL:** https://code.claude.com/docs/en/goal
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (/goal)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O `/goal` define uma condição de conclusão; depois de cada turno, um modelo avaliador confere se ela vale e, se não, o Claude começa outro turno sozinho. O avaliador só julga o que apareceu na conversa, não roda comandos. Vale só na sessão; um hook `Stop` faz o mesmo em toda sessão do escopo.

## O que foi lido

- [/goal](https://code.claude.com/docs/en/goal): uso, `/goal clear`, avaliador, erros que limpam ou pausam o goal, `claude -p "/goal …"`, comparação com `/loop` e hook `Stop`.

## Insights acionáveis

### Insight 1 — /goal: condição de conclusão que mantém o Claude trabalhando

- **Ação:** escrever a condição como algo que a saída do Claude demonstra, com cláusula de parada
- **Quando importa:** migração ou tarefa longa com fim verificável
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Goal › How evaluation works
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/usar-goal/SKILL.md`](../claude/skills/usar-goal/SKILL.md) (usuario)

## Conflitos

- **/goal × hook Stop:** o `/goal` é atalho da sessão; o hook `Stop` vive no settings e vale em toda sessão do escopo. Para regra permanente, hook.
- **Avaliador × verdade:** o avaliador lê a conversa; se o Claude não mostrar a saída do teste, a condição não é provada. Peça que cole a saída.
- **Cota:** cada turno extra consome uso.

## Pendências

Testar um `/goal` numa conversão com testes Jest (fonte 031).
