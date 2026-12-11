---
title: "TR-236 ADEMPIERE__AD_WORKBENCH"
order: 635
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c4517f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-236 ADEMPIERE__AD_WORKBENCH

|  |  |
|---|---|
| ID | TR-236 |
| Input | `bronze_idem_ADEMPIERE.AD_WORKBENCH` (from [ADEMPIERE.AD_WORKBENCH](../../source/tables/adempiere.ad_workbench.md)) |
| Output | `silver_ADEMPIERE.AD_WORKBENCH` — [model page](../../target/silver/tables/adempiere__ad_workbench.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WORKBENCH`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_WORKBENCH_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_WORKBENCH_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_WORKBENCH_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_COLUMN_ID`, `AD_IMAGE_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1089 | `silver_ADEMPIERE.AD_WORKBENCH`: `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_ORG_ID`, `AD_WORKBENCH_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-1934 | `silver_ADEMPIERE.AD_WORKBENCH` has one row per `AD_WORKBENCH_ID`. | unique: not run |
| CON-3360 | `ADEMPIERE__AD_WORKBENCH`.`AD_COLOR_ID` references ADEMPIERE__AD_COLOR."AD_COLOR_ID". | relationships → ADEMPIERE__AD_COLOR."AD_COLOR_ID": not run |
| CON-3361 | `ADEMPIERE__AD_WORKBENCH`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3362 | `ADEMPIERE__AD_WORKBENCH`.`AD_IMAGE_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-3363 | `ADEMPIERE__AD_WORKBENCH`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_WORKBENCH_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_WORKBENCH` — [model page](../../target/silver/tables/adempiere__ad_workbench.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_workbench-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
