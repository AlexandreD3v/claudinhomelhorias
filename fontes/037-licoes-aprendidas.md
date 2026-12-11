# Fonte 037 — Arquivo de lições aprendidas ("erros que não repetimos") importado no CLAUDE.md

- **URL:** https://www.linkedin.com/posts/florencia-meil%C3%A1n-65b74512_claudecode-ai-netsuitedev-activity-7424098385919401984-Bk4E
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Florencia Meilán (PM da Oracle NetSuite, post no LinkedIn) + documentação oficial de memória
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Florencia Meilán descreve um arquivo de lições que o Claude atualiza quando erra, e trata o CLAUDE.md como código: se o Claude ignora uma regra, o arquivo está longo; se pergunta algo que já está escrito, a frase está ambígua. A doc de memória pede CLAUDE.md curto e permite importar arquivos com `@`. Vira um trecho de CLAUDE.md que importa `licoes-aprendidas.md`.

## O que foi lido

- [Post](https://www.linkedin.com/posts/florencia-meil%C3%A1n-65b74512_claudecode-ai-netsuitedev-activity-7424098385919401984-Bk4E) (2 fev 2026, lido por busca): arquivo de lições, CLAUDE.md como código.
- [Memória](https://code.claude.com/docs/en/memory): CLAUDE.md abaixo de ~200 linhas; importação com `@caminho`.

## Insights acionáveis

### Insight 1 — lições fora do CLAUDE.md

- **Ação:** colar o trecho e criar `licoes-aprendidas.md`
- **Quando importa:** quando o mesmo erro volta entre sessões
- **Tipo de artefato:** trecho de CLAUDE.md
- **Destino de instalação:** projeto
- **Seção de origem:** Memory › imports, tamanho
- **Conferido na doc oficial:** sim para import e tamanho; a prática é pessoal

## Artefatos gerados

- [`claude/snippets/claude-md-licoes-aprendidas.md`](../claude/snippets/claude-md-licoes-aprendidas.md) (projeto)

## Conflitos

- **Prática pessoal × oficial:** o post é de uma PM da Oracle, mas é relato pessoal; a doc oficial só garante import e tamanho.
- **Sobreposição:** a 005 (handoff) guarda o estado da tarefa; a 013 (auto memory) anota sozinha. Aqui a novidade é o arquivo de lições separado e a regra de promover lição a regra ou hook.

## Pendências

Usar numa conversão real e ver se o arquivo cresce com lições úteis ou com ruído.
