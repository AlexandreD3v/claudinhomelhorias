# Fonte 057 — Dynamic workflows: muitos subagentes guiados por um script reexecutável

- **URL:** https://code.claude.com/docs/en/workflows
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (Dynamic workflows)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Um workflow é um script que orquestra muitos agentes em segundo plano, com agentes verificadores que conferem as conclusões; o relatório marca como "não verificado" o que não deu para checar. Pode ser salvo como comando. Está em todos os planos pagos; no Pro, liga em `/config`. Custa caro: há aviso de workflow grande.

## O que foi lido

- [Dynamic workflows](https://code.claude.com/docs/en/workflows): disponibilidade, aprovação do plano, `/workflows`, teclas (pausar, salvar), verificadores, relatório com itens não verificados.

## Insights acionáveis

### Insight 1 — Dynamic workflows: muitos subagentes guiados por um script reexecutável

- **Ação:** usar para lote grande, com orçamento e aprovação do plano
- **Quando importa:** auditoria ou conversão em lote de muitos arquivos
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Dynamic workflows
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/usar-workflows-dinamicos/SKILL.md`](../claude/skills/usar-workflows-dinamicos/SKILL.md) (usuario)

## Conflitos

- **Lote × custo:** muitos agentes multiplicam o uso; defina orçamento e pilote num subconjunto.
- **Workflow × /batch × agent teams:** workflow segue um script; `/batch` (fonte 058) divide em unidades com worktree; escolha pelo tipo de tarefa.

## Pendências

Pilotar um workflow numa auditoria pequena e medir o custo.
