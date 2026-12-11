---
title: "TR-237 ADEMPIERE__AD_WORKBENCHWINDOW"
order: 636
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.417592
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-237 ADEMPIERE__AD_WORKBENCHWINDOW

|  |  |
|---|---|
| ID | TR-237 |
| Input | `bronze_idem_ADEMPIERE.AD_WORKBENCHWINDOW` (from [ADEMPIERE.AD_WORKBENCHWINDOW](../../source/tables/adempiere.ad_workbenchwindow.md)) |
| Output | `silver_ADEMPIERE.AD_WORKBENCHWINDOW` — [model page](../../target/silver/tables/adempiere__ad_workbenchwindow.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WORKBENCHWINDOW`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_WORKBENCHWINDOW_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_WORKBENCHWINDOW_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPRIMARY` = computed as `CASE "ISPRIMARY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_WORKBENCHWINDOW_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_WORKBENCH_ID`, `SEQNO`, `AD_WINDOW_ID`, `AD_FORM_ID`, `AD_PROCESS_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1090 | `silver_ADEMPIERE.AD_WORKBENCHWINDOW`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKBENCHWINDOW_ID`, `AD_WORKBENCH_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISPRIMARY`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-1935 | `silver_ADEMPIERE.AD_WORKBENCHWINDOW` has one row per `AD_WORKBENCHWINDOW_ID`. | unique: not run |
| CON-3364 | `ADEMPIERE__AD_WORKBENCHWINDOW`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID". | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID": not run |
| CON-3365 | `ADEMPIERE__AD_WORKBENCHWINDOW`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-3366 | `ADEMPIERE__AD_WORKBENCHWINDOW`.`AD_TASK_ID` references ADEMPIERE__AD_TASK."AD_TASK_ID". | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID": not run |
| CON-3367 | `ADEMPIERE__AD_WORKBENCHWINDOW`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-3368 | `ADEMPIERE__AD_WORKBENCHWINDOW`.`AD_WORKBENCH_ID` references ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID". | relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID": not run |
| CON-3369 | `ADEMPIERE__AD_WORKBENCHWINDOW`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_WORKBENCHWINDOW_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_WORKBENCHWINDOW` — [model page](../../target/silver/tables/adempiere__ad_workbenchwindow.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_workbenchwindow-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
