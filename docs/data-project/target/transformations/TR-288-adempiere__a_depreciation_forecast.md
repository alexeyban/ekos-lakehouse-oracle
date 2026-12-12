---
title: "TR-288 ADEMPIERE__A_DEPRECIATION_FORECAST"
order: 687
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4afb16
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-288 ADEMPIERE__A_DEPRECIATION_FORECAST

How `silver_ADEMPIERE.A_DEPRECIATION_FORECAST` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-288 |
| Input | `bronze_idem_ADEMPIERE.A_DEPRECIATION_FORECAST` (from [ADEMPIERE.A_DEPRECIATION_FORECAST](../../source/data-model/a/a_depreciation_forecast.md)) |
| Output | `silver_ADEMPIERE.A_DEPRECIATION_FORECAST` — [model page](../../target/silver/tables/adempiere__a_depreciation_forecast.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_DEPRECIATION_FORECAST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_DEPRECIATION_FORECAST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_DEPRECIATION_FORECAST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `A_DEPRECIATION_FORECAST_ID`, `AD_CLIENT_ID`, `A_END_ASSET_ID`, `CREATED`, `DATEDOC`, `POSTINGTYPE`, `UPDATEDBY`, `UPDATED`, `CREATEDBY`, `A_START_ASSET_ID`, `AD_ORG_ID`, `A_DEPRECIATION_FORECAST_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1682 | `silver_ADEMPIERE.A_DEPRECIATION_FORECAST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_DEPRECIATION_FORECAST_ID`, `A_END_ASSET_ID`, `A_START_ASSET_ID`, `CREATED`, `CREATEDBY`, `DATEDOC`, `ISACTIVE`, `POSTINGTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-218 | `ADEMPIERE__A_DEPRECIATION_FORECAST`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |
| CON-2527 | `silver_ADEMPIERE.A_DEPRECIATION_FORECAST` has one row per `A_DEPRECIATION_FORECAST_ID`. | unique: not run |
| CON-4118 | `ADEMPIERE__A_DEPRECIATION_FORECAST`.`A_END_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-4119 | `ADEMPIERE__A_DEPRECIATION_FORECAST`.`A_START_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_DEPRECIATION_FORECAST_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_DEPRECIATION_FORECAST` — [model page](../../target/silver/tables/adempiere__a_depreciation_forecast.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_depreciation_forecast-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
