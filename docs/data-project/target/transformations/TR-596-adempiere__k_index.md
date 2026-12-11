---
title: "TR-596 ADEMPIERE__K_INDEX"
order: 995
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.030c56
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-596 ADEMPIERE__K_INDEX

|  |  |
|---|---|
| ID | TR-596 |
| Input | `bronze_idem_ADEMPIERE.K_INDEX` (from [ADEMPIERE.K_INDEX](../../source/tables/adempiere.k_index.md)) |
| Output | `silver_ADEMPIERE.K_INDEX` — [model page](../../target/silver/tables/adempiere__k_index.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.K_INDEX`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `K_INDEX_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `K_INDEX_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `K_INDEX_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `KEYWORD`, `EXCERPT`, `AD_TABLE_ID`, `RECORD_ID`, `SOURCEUPDATED` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1446 | `silver_ADEMPIERE.K_INDEX`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `KEYWORD`, `K_INDEX_ID`, `RECORD_ID`, `SOURCEUPDATED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2289 | `silver_ADEMPIERE.K_INDEX` has one row per `K_INDEX_ID`. | unique: not run |
| CON-4907 | `ADEMPIERE__K_INDEX`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-4908 | `ADEMPIERE__K_INDEX`.`CM_WEBPROJECT_ID` references ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID". | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID": not run |
| CON-4909 | `ADEMPIERE__K_INDEX`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4910 | `ADEMPIERE__K_INDEX`.`R_REQUESTTYPE_ID` references ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID". | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each K_INDEX_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.K_INDEX` — [model page](../../target/silver/tables/adempiere__k_index.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__k_index-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
