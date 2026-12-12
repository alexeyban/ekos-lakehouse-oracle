---
title: "TR-826 ADEMPIERE__T_REPORT"
order: 1225
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.bf8820
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-826 ADEMPIERE__T_REPORT

How `silver_ADEMPIERE.T_REPORT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-826 |
| Input | `bronze_idem_ADEMPIERE.T_REPORT` (from [ADEMPIERE.T_REPORT](../../source/tables/adempiere.t_report.md)) |
| Output | `silver_ADEMPIERE.T_REPORT` — [model page](../../target/silver/tables/adempiere__t_report.md) |
| Type | pass-through |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.T_REPORT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
5. (result) Pass through `AD_PINSTANCE_ID`, `PA_REPORTLINE_ID`, `RECORD_ID`, `FACT_ACCT_ID`, `SEQNO`, `LEVELNO`, `NAME`, `DESCRIPTION`, `COL_0`, `COL_2`, `COL_1`, `COL_3` and 28 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2217 | `silver_ADEMPIERE.T_REPORT`: `AD_PINSTANCE_ID`, `FACT_ACCT_ID`, `PA_REPORTLINE_ID`, `RECORD_ID` never NULL. | not_null (4 columns): not run 4 |
| CON-3060 | `silver_ADEMPIERE.T_REPORT` has one row per `AD_PINSTANCE_ID`, `PA_REPORTLINE_ID`, `RECORD_ID`, `FACT_ACCT_ID`. | unique combination (AD_PINSTANCE_ID, PA_REPORTLINE_ID, RECORD_ID, FACT_ACCT_ID): not run |
| CON-6423 | `ADEMPIERE__T_REPORT`.`AD_PINSTANCE_ID` references ADEMPIERE__AD_PINSTANCE."AD_PINSTANCE_ID". | relationships → ADEMPIERE__AD_PINSTANCE."AD_PINSTANCE_ID": not run |
| CON-6424 | `ADEMPIERE__T_REPORT`.`PA_REPORTLINE_ID` references ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID". | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 7 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.T_REPORT` — [model page](../../target/silver/tables/adempiere__t_report.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__t_report-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
