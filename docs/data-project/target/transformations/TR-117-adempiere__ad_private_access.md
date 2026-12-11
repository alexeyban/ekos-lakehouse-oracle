---
title: "TR-117 ADEMPIERE__AD_PRIVATE_ACCESS"
order: 516
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f0c59e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-117 ADEMPIERE__AD_PRIVATE_ACCESS

|  |  |
|---|---|
| ID | TR-117 |
| Input | `bronze_idem_ADEMPIERE.AD_PRIVATE_ACCESS` (from [ADEMPIERE.AD_PRIVATE_ACCESS](../../source/tables/adempiere.ad_private_access.md)) |
| Output | `silver_ADEMPIERE.AD_PRIVATE_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_private_access.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRIVATE_ACCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USER_ID`, `AD_TABLE_ID`, `RECORD_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USER_ID`, `AD_TABLE_ID`, `RECORD_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_USER_ID`, `AD_TABLE_ID`, `RECORD_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_PRIVATE_ACCESS_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1816 | `silver_ADEMPIERE.AD_PRIVATE_ACCESS` has one row per `AD_USER_ID`, `AD_TABLE_ID`, `RECORD_ID`. | unique combination (AD_USER_ID, AD_TABLE_ID, RECORD_ID): not run |
| CON-2949 | `ADEMPIERE__AD_PRIVATE_ACCESS`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-2950 | `ADEMPIERE__AD_PRIVATE_ACCESS`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-970 | `silver_ADEMPIERE.AD_PRIVATE_ACCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `RECORD_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USER_ID, AD_TABLE_ID, RECORD_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PRIVATE_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_private_access.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_private_access-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
