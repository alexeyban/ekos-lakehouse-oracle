---
title: "TR-727 ADEMPIERE__M_WAREHOUSE"
order: 1126
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.9c5259
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-727 ADEMPIERE__M_WAREHOUSE

|  |  |
|---|---|
| ID | TR-727 |
| Input | `bronze_idem_ADEMPIERE.M_WAREHOUSE` (from [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md)) |
| Output | `silver_ADEMPIERE.M_WAREHOUSE` — [model page](../../target/silver/tables/adempiere__m_warehouse.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_WAREHOUSE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISINTRANSIT` = computed as `CASE "ISINTRANSIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISDISALLOWNEGATIVEINV` = computed as `CASE "ISDISALLOWNEGATIVEINV" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `M_WAREHOUSE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `C_LOCATION_ID`, `SEPARATOR` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1577 | `silver_ADEMPIERE.M_WAREHOUSE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_LOCATION_ID`, `ISACTIVE`, `ISDISALLOWNEGATIVEINV`, `M_WAREHOUSE_ID`, `NAME`, `SEPARATOR`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (13 columns): not run 13 |
| CON-2420 | `silver_ADEMPIERE.M_WAREHOUSE` has one row per `M_WAREHOUSE_ID`. | unique: not run |
| CON-5458 | `ADEMPIERE__M_WAREHOUSE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-5459 | `ADEMPIERE__M_WAREHOUSE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5460 | `ADEMPIERE__M_WAREHOUSE`.`C_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-5461 | `ADEMPIERE__M_WAREHOUSE`.`M_RESERVELOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5462 | `ADEMPIERE__M_WAREHOUSE`.`M_WAREHOUSESOURCE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_WAREHOUSE` — [model page](../../target/silver/tables/adempiere__m_warehouse.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_warehouse-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
