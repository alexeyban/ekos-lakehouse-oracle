---
title: "TR-277 ADEMPIERE__A_ASSET_REVAL_INDEX"
order: 676
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.cb2392
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-277 ADEMPIERE__A_ASSET_REVAL_INDEX

How `silver_ADEMPIERE.A_ASSET_REVAL_INDEX` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-277 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_REVAL_INDEX` (from [ADEMPIERE.A_ASSET_REVAL_INDEX](../../source/data-model/a/a_asset_reval_index.md)) |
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
| CON-1671 | `silver_ADEMPIERE.A_ASSET_REVAL_INDEX`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_REVAL_INDEX_ID`, `A_EFFECTIVE_DATE`, `A_REVAL_CODE`, `A_REVAL_MULTIPLIER`, `A_REVAL_RATE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-200 | `ADEMPIERE__A_ASSET_REVAL_INDEX`.`A_REVAL_CODE`: accepted values `R01` Revaluation Code #1, `R02` Revaluation Code #2, `R03` Revaluation Code #3 (from application code). | accepted values `R01` Revaluation Code #1, `R02` Revaluation Code #2, `R03` Revaluation Code #3: not run |
| CON-201 | `ADEMPIERE__A_ASSET_REVAL_INDEX`.`A_REVAL_MULTIPLIER`: accepted values `FAC` Factor, `IND` Index (from application code). | accepted values `FAC` Factor, `IND` Index: not run |
| CON-2516 | `silver_ADEMPIERE.A_ASSET_REVAL_INDEX` has one row per `A_ASSET_REVAL_INDEX_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_REVAL_INDEX_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_REVAL_INDEX` — [model page](../../target/silver/tables/adempiere__a_asset_reval_index.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_reval_index-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
