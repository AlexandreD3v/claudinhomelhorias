# Fonte 043 — suitescript-verify: probes em sandbox para verificar comportamento (experimental, só guia)

- **URL:** https://github.com/nemchik/suitescript-verify
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** nemchik/suitescript-verify (comunitário, MIT, autor único)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

CLI comunitário que roda probes só em sandbox, com aprovação humana para cada escrita e saída sem identificadores, para o agente verificar o que um módulo faz em vez de supor. Publicado há dias, autor único, não auditado: vira só uma skill-guia sob demanda.

## O que foi lido

- [README e guide/agents.md](https://github.com/nemchik/suitescript-verify): só sandbox, aprovação de escrita, saída limpa, setup com certificado/papel/runner, não aceita a licença da Oracle.

## Insights acionáveis

### Insight 1 — verificar em vez de supor

- **Ação:** avaliar com calma num sandbox descartável
- **Quando importa:** dúvida de comportamento que a doc não resolve
- **Tipo de artefato:** skill (guia, sob demanda)
- **Destino de instalação:** usuario
- **Seção de origem:** README do pacote
- **Conferido na doc oficial:** não há doc oficial; pacote comunitário

## Artefatos gerados

- [`claude/skills/verificar-em-sandbox/SKILL.md`](../claude/skills/verificar-em-sandbox/SKILL.md) (usuario; experimental, não instala)

## Conflitos

- **Útil × maduro:** a ideia é boa (prova em vez de suposição), mas o pacote é de 9 dez 2026, autor único e não auditado. Por isso fica como guia.
- **Setup na conta:** exige deploy de um runner; isso é tarefa de pessoa, não do Claude.

## Pendências

Ler o código do pacote e avaliar num sandbox descartável.
