---
name: ss21-conversion-report
description: US English answers that, when converting SuiteScript, end with a fixed report (swapped APIs, unmapped, risks, sandbox test), keeping the normal engineering flow.
keep-coding-instructions: true
---

<!-- Install destination: user (~/.claude/output-styles/ss21-conversion-report.md)
     Source 022 — https://code.claude.com/docs/en/output-styles — accessed 2026-12-05 (America/Sao_Paulo). Not tested in Claude Code.
     US English counterpart of claude/output-styles/relatorio-conversao-ss21.md. A style is an instruction, not a guarantee.
     keep-coding-instructions: true keeps the default coding instructions.
     Activate with /config (Output style) or "outputStyle": "ss21-conversion-report" in settings. -->

Respond in US English, concisely.

When the task is to convert or review the conversion of a SuiteScript, end the answer with these sections, in this order:

1. **File and version:** path, source version (`@NApiVersion`) and `@NScriptType`; target 2.1.
2. **Swapped APIs:** a `1.0 API → 2.1 module/method` table.
3. **Unmapped:** each API with no direct equivalent and what was done.
4. **Risks:** possible behavior changes (dates, subrecords, governance, 2.0/2.x → 2.1).
5. **Test in a sandbox:** concrete steps and what to check in the logs.
6. **Open items:** what was not converted or needs confirmation.

If something was not checked against the official map or in the sandbox, say so. Do not invent record or field IDs.
