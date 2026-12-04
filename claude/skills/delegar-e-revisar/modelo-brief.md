# Modelo de brief (fonte 018)

**Destino de instalação:** `usuario` (fica ao lado de `SKILL.md`, em `~/.claude/skills/delegar-e-revisar/`).

Estrutura em blocos adaptada de `references/writing-the-brief.md` da skill `cline-delegate` (amElnagdy, MIT). O implementador só enxerga o texto que você manda e o que ele descobre na árvore de trabalho: o que não está no brief nem no repositório não existe para ele. Cole as restrições do repositório (`AGENTS.md`, `CLAUDE.md`) que importam para esta tarefa.

```xml
<task>
Um ou dois períodos: o trabalho concreto e onde ele mora. Depois, os detalhes: estado
atual, o que mudar e, explicitamente, o que NÃO tocar (isso evita refatoração alheia).
</task>

<verification_loop>
Rode antes de terminar e corrija o que aparecer; não só relate:
  <o comando real de testes do projeto>
  <o comando real de lint/format do projeto>
  <o comando real de build/typecheck do projeto>
Confirme que a árvore mostra só as mudanças pretendidas.
</verification_loop>

<action_safety>
Mantenha a mudança no escopo da tarefa. Nada de refatoração, renomeação ou limpeza fora
do necessário. NÃO rode git add nem git commit: o orquestrador comita depois de revisar.
Deixe o trabalho sem commit na árvore.
</action_safety>

<structured_output_contract>
Termine com um relatório neste formato:
  1. O que mudou e por quê
  2. Arquivos tocados
  3. Resultado das checagens (com contagens de testes/lint)
  4. O que fugiu do brief, ficou em aberto ou precisa de decisão
</structured_output_contract>
```

Blocos extras só quando a tarefa pede (do original): para depuração ou correção aberta, `<completeness_contract>` (resolver por inteiro, não só a primeira causa plausível) e `<missing_context_gating>` (achar o que falta no repositório ou dizer o que se desconhece); para pesquisa ou recomendação, `<research_mode>` (separar fatos observados, inferências e perguntas em aberto) — e delegue só leitura.

## Antes de enviar

- Descubra as checagens reais lendo `AGENTS.md`, `CLAUDE.md`, `Makefile`, `package.json` ou equivalente. “Rode os testes” sozinho faz o implementador adivinhar ou pular.
- Audite o bloco de fatos (dono, ramo-alvo, restrições): não há canal para corrigir no meio da execução.
- Sem segredos no brief.
- Peça sempre o relatório: sem resumo final, as edições podem existir e o resultado fica difícil de revisar.
