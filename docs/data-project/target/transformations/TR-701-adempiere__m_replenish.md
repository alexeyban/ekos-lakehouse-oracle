---
title: "TR-701 ADEMPIERE__M_REPLENISH"
order: 1100
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.39fbc8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-701 ADEMPIERE__M_REPLENISH

How `silver_ADEMPIERE.M_REPLENISH` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-701 |
| Input | `bronze_idem_ADEMPIERE.M_REPLENISH` (from [ADEMPIERE.M_REPLENISH](../../source/data-model/m/m_replenish.md)) |
| Output | `silver_ADEMPIERE.M_REPLENISH` — [model page](../../target/silver/tables/adempiere__m_replenish.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_REPLENISH`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `REPLENISHTYPE`, `LEVEL_MIN`, `LEVEL_MAX`, `M_WAREHOUSESOURCE_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2092 | `silver_ADEMPIERE.M_REPLENISH`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LEVEL_MAX`, `LEVEL_MIN`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `REPLENISHTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2935 | `silver_ADEMPIERE.M_REPLENISH` has one row per `M_PRODUCT_ID`, `M_WAREHOUSE_ID`. | unique combination (M_PRODUCT_ID, M_WAREHOUSE_ID): not run |
| CON-428 | `ADEMPIERE__M_REPLENISH`.`REPLENISHTYPE`: accepted values `0` Manual, `1` Reorder below Minimum Level, `2` Maintain Maximum Level, `9` Custom (from application code). | accepted values `0` Manual, `1` Reorder below Minimum Level, `2` Maintain Maximum Level, `9` Custom: not run |
| CON-5895 | `ADEMPIERE__M_REPLENISH`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5896 | `ADEMPIERE__M_REPLENISH`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5897 | `ADEMPIERE__M_REPLENISH`.`M_WAREHOUSESOURCE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5898 | `ADEMPIERE__M_REPLENISH`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_REPLENISH` — [model page](../../target/silver/tables/adempiere__m_replenish.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_replenish-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
