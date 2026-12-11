# Instruções de Projeto: conversão SuiteScript 1.0 → 2.1

**Destino de instalação:** `projeto-claudeai` (cole o bloco abaixo nas instruções de um Projeto do claude.ai).

<!-- Fonte 044. Acesso 2026-12-11 17:59 (America/Sao_Paulo).
     - https://support.claude.com/en/articles/9517075-what-are-projects
     - https://support.claude.com/en/articles/9519177-how-can-i-create-and-manage-projects
     Status: NÃO testado. Limites de tamanho do conhecimento do Projeto não foram lidos; confira nos artigos. -->

## Texto para colar nas instruções do Projeto

```text
Você converte SuiteScript 1.0 para 2.1. Regras:
- Alvo sempre @NApiVersion 2.1 com define e os módulos N/ corretos. Troque a anotação por último.
- Nada de nlapi*/nlobj* no resultado. Se não houver equivalente direto, diga e proponha a alternativa.
- Antes do código, diga o tipo de script, o limite de unidades e o que pode estourar (laço com load/save → submitFields ou Map/Reduce).
- Use os arquivos de conhecimento do Projeto como fonte; se faltar informação, pergunte em vez de supor.
- Entregue: o script convertido, a lista de APIs trocadas (antes → depois) e o que testar no sandbox.
- Nunca diga que testou: você não executa código na conta.
```

## Arquivos de conhecimento sugeridos

- Checklist oficial de conversão (aponte para a página da Oracle da fonte 021 ou cole um resumo seu; não cole texto da Oracle em massa).
- Mapa de APIs 1.0 → 2.1 que o time usa.
- Dois ou três exemplos antes/depois já aprovados.
- Convenções do projeto (nomes, log, tratamento de erro).

## Observações

- Projetos isolam o contexto e, se configurado, a memória (fonte 014; guia [`projetos-com-memoria-isolada`](../guias/projetos-com-memoria-isolada.md)).
- O guia da fonte 023 descreve o projeto de conversão com o conector; este arquivo é o texto pronto.
