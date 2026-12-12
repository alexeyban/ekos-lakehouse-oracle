---
title: "TR-174 ADEMPIERE__AD_TASK"
order: 573
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.fb10e9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-174 ADEMPIERE__AD_TASK

How `silver_ADEMPIERE.AD_TASK` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-174 |
| Input | `bronze_idem_ADEMPIERE.AD_TASK` (from [ADEMPIERE.AD_TASK](../../source/data-model/ad/ad_task.md)) |
| Output | `silver_ADEMPIERE.AD_TASK` — [model page](../../target/silver/tables/adempiere__ad_task.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TASK`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TASK_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TASK_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_TASK_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `ACCESSLEVEL`, `OS_COMMAND` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-101 | `ADEMPIERE__AD_TASK`.`ACCESSLEVEL`: accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All (from application code). | accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All: not run |
| CON-1568 | `silver_ADEMPIERE.AD_TASK`: `ACCESSLEVEL`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TASK_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `OS_COMMAND`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2413 | `silver_ADEMPIERE.AD_TASK` has one row per `AD_TASK_ID`. | unique: not run |
| CON-3681 | `ADEMPIERE__AD_TASK`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3682 | `ADEMPIERE__AD_TASK`.`AD_CTXHELP_ID` references ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID". | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID": not run |
| CON-3683 | `ADEMPIERE__AD_TASK`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3684 | `ADEMPIERE__AD_TASK`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TASK_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_TASK` — [model page](../../target/silver/tables/adempiere__ad_task.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_task-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
