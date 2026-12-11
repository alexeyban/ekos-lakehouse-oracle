---
title: "TR-277 ADEMPIERE__A_ASSET_REVAL_INDEX"
order: 676
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3f5c53
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-277 ADEMPIERE__A_ASSET_REVAL_INDEX

|  |  |
|---|---|
| ID | TR-277 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_REVAL_INDEX` (from [ADEMPIERE.A_ASSET_REVAL_INDEX](../../source/tables/adempiere.a_asset_reval_index.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_REVAL_INDEX` — [model page](../../target/silver/tables/adempiere__a_asset_reval_index.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_REVAL_INDEX`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_REVAL_INDEX_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_REVAL_INDEX_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_ASSET_REVAL_INDEX_ID`, `AD_CLIENT_ID`, `A_EFFECTIVE_DATE`, `A_REVAL_MULTIPLIER`, `CREATED`, `UPDATEDBY`, `UPDATED`, `CREATEDBY`, `A_REVAL_RATE`, `A_REVAL_CODE`, `AD_ORG_ID`, `A_ASSET_REVAL_INDEX_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-200 | `ADEMPIERE__A_ASSET_REVAL_INDEX`.`A_REVAL_CODE`: accepted_values ['R01', 'R02', 'R03'] (from application code). | accepted_values ['R01', 'R02', 'R03']: not run |
| BR-201 | `ADEMPIERE__A_ASSET_REVAL_INDEX`.`A_REVAL_MULTIPLIER`: accepted_values ['FAC', 'IND'] (from application code). | accepted_values ['FAC', 'IND']: not run |
| CON-1130 | `silver_ADEMPIERE.A_ASSET_REVAL_INDEX`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_REVAL_INDEX_ID`, `A_EFFECTIVE_DATE`, `A_REVAL_CODE`, `A_REVAL_MULTIPLIER`, `A_REVAL_RATE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-1975 | `silver_ADEMPIERE.A_ASSET_REVAL_INDEX` has one row per `A_ASSET_REVAL_INDEX_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_REVAL_INDEX_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_REVAL_INDEX` — [model page](../../target/silver/tables/adempiere__a_asset_reval_index.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_reval_index-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
