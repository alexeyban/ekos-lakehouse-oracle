---
title: "TR-176 ADEMPIERE__AD_TASK_ACCESS"
order: 575
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c3284e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-176 ADEMPIERE__AD_TASK_ACCESS

|  |  |
|---|---|
| ID | TR-176 |
| Input | `bronze_idem_ADEMPIERE.AD_TASK_ACCESS` (from [ADEMPIERE.AD_TASK_ACCESS](../../source/tables/adempiere.ad_task_access.md)) |
| Output | `silver_ADEMPIERE.AD_TASK_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_task_access.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TASK_ACCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TASK_ID`, `AD_ROLE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TASK_ID`, `AD_ROLE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISREADWRITE` = computed as `CASE "ISREADWRITE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_TASK_ID`, `AD_ROLE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_TASK_ACCESS_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1029 | `silver_ADEMPIERE.AD_TASK_ACCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_TASK_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISREADWRITE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-1874 | `silver_ADEMPIERE.AD_TASK_ACCESS` has one row per `AD_TASK_ID`, `AD_ROLE_ID`. | unique combination (AD_TASK_ID, AD_ROLE_ID): not run |
| CON-3147 | `ADEMPIERE__AD_TASK_ACCESS`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3148 | `ADEMPIERE__AD_TASK_ACCESS`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3149 | `ADEMPIERE__AD_TASK_ACCESS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-3150 | `ADEMPIERE__AD_TASK_ACCESS`.`AD_TASK_ID` references ADEMPIERE__AD_TASK."AD_TASK_ID". | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TASK_ID, AD_ROLE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_TASK_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_task_access.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_task_access-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
