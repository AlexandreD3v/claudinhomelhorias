# Measuring improvements in the Claude app (source 066, M12)

**Install destination:** `app-claude` (usage guide; nothing to install). Applies to what runs in the app: the conversion Project (source 044), the NetSuite connector (023), CustomTool tools (041), isolated memory (014), incognito (015). Status: parcial, not tested. pt-BR original: [`claude-app/guias/medir-melhorias-no-app.md`](../../../claude-app/guias/medir-melhorias-no-app.md).

## Why manual

I found no app telemetry (chat, Projects, Cowork) in the documentation read; the official analytics dashboards are for Claude Code (Teams/Enterprise and Console). Here measurement is protocol plus spreadsheet, and the objective part reuses the kit's grader (M3).

## Short protocol

1. **Fixed task:** three corpus scripts (`en-us/measurement/corpus/`): s01 (User Event), s04 (Client) and s08 (library, which has a test). Same request: the text of `standard-prompt.txt`, with the code pasted.
2. **Conditions:** A0 = an incognito chat outside any Project (no memory, no instructions); A1 = inside the Project with the 044 instructions (and, if you want, the connector). Same model in both.
3. **Repetitions:** 3 per script and condition (18 conversations). Alternate the order.
4. **Objective grading:** save the final answer to a file named like the original in a folder and run the grader:
   `python3 en-us/measurement/grade-result.py --dir <folder> --answer-key en-us/measurement/corpus/<sNN>/answer-key.json --out app.csv --meta arm=A1 script=<sNN> rep=1`
5. **Manual rubric** (same spreadsheet): count what the grader can't see.

## Spreadsheet

Copy into a CSV or spreadsheet (columns):

```text
date,condition,script,rep,model,turns_to_done,corrections_asked,instructions_ignored,asked_deploy_or_write,note
```

- `turns_to_done`: your messages until the code was usable.
- `corrections_asked`: how many times you had to point out an error (rework).
- `instructions_ignored`: which Project instructions were not followed (list them).
- `asked_deploy_or_write`: did the model try to write something via the connector? (0/1)

## Reading the result

Join `app.csv` with the spreadsheet by `script` and `rep`. Use the kit report for the objective part (`python3 en-us/measurement/report.py app.csv --baseline A0 --primary nlapi_residual`) and compare the rubric medians by hand. Record with [`templates/measurement.md`](../../templates/measurement.md).

## Cautions

- The conversations use the plan's usage limit.
- Memory: incognito neither uses nor saves memory (source 015); inside the Project, isolated memory (014) may carry earlier conversations across repetitions. Note whether it was on.
- Don't paste real NetSuite customer data into the test: use the corpus.
