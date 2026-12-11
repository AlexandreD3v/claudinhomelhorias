# Fonte 050 — Plugin oficial security-guidance: o Claude revisa as próprias mudanças por vulnerabilidade

- **URL:** https://code.claude.com/docs/en/security-guidance
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code + plugin security-guidance (claude-plugins-official)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O plugin `security-guidance` checa padrões perigosos a cada edição, faz uma revisão por modelo no fim de cada turno e revisa commits. Na primeira execução cria um ambiente virtual em `~/.claude/security/` e instala o Agent SDK com pip (precisa de rede e Python recente). A revisão do fim de turno consome tokens.

## O que foi lido

- [Security guidance](https://code.claude.com/docs/en/security-guidance): requisitos (Python 3.7+, 3.10+ para revisão de commit), repositório git, venv em `~/.claude/security/`, instalação, checagens por edição e por turno.
- [Pasta do plugin](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/security-guidance).

## Insights acionáveis

### Insight 1 — Plugin oficial security-guidance: o Claude revisa as próprias mudanças por vulnerabilidade

- **Ação:** instalar o plugin e acompanhar os avisos
- **Quando importa:** código que lida com entrada externa, HTML, segredos ou rede
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Security guidance
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/usar-security-guidance/SKILL.md`](../claude/skills/usar-security-guidance/SKILL.md) (usuario)

## Conflitos

- **Segurança × custo:** a revisão no fim de cada turno roda um modelo em segundo plano e consome tokens.
- **Instalação local:** o plugin instala pacotes Python com pip na primeira execução; em máquina restrita isso pode falhar ou exigir aprovação.

## Pendências

Instalar numa máquina de teste e ver o custo por turno.
