---
title: "TR-641 ADEMPIERE__M_FORECASTLINE"
order: 1040
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.9bb48a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-641 ADEMPIERE__M_FORECASTLINE

|  |  |
|---|---|
| ID | TR-641 |
| Input | `bronze_idem_ADEMPIERE.M_FORECASTLINE` (from [ADEMPIERE.M_FORECASTLINE](../../source/tables/adempiere.m_forecastline.md)) |
| Output | `silver_ADEMPIERE.M_FORECASTLINE` — [model page](../../target/silver/tables/adempiere__m_forecastline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_FORECASTLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_FORECASTLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_FORECASTLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_FORECASTLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_FORECAST_ID`, `C_PERIOD_ID`, `QTY`, `M_PRODUCT_ID`, `QTYCALCULATED` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1491 | `silver_ADEMPIERE.M_FORECASTLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PERIOD_ID`, `DATEPROMISED`, `ISACTIVE`, `M_FORECASTLINE_ID`, `M_FORECAST_ID`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `QTY`, `QTYCALCULATED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2334 | `silver_ADEMPIERE.M_FORECASTLINE` has one row per `M_FORECASTLINE_ID`. | unique: not run |
| CON-5025 | `ADEMPIERE__M_FORECASTLINE`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |
| CON-5026 | `ADEMPIERE__M_FORECASTLINE`.`M_FORECAST_ID` references ADEMPIERE__M_FORECAST."M_FORECAST_ID". | relationships → ADEMPIERE__M_FORECAST."M_FORECAST_ID": not run |
| CON-5027 | `ADEMPIERE__M_FORECASTLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5028 | `ADEMPIERE__M_FORECASTLINE`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5029 | `ADEMPIERE__M_FORECASTLINE`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_FORECASTLINE_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_FORECASTLINE` — [model page](../../target/silver/tables/adempiere__m_forecastline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_forecastline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
