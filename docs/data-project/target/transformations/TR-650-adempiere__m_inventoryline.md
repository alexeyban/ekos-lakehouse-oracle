---
title: "TR-650 ADEMPIERE__M_INVENTORYLINE"
order: 1049
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.0d647a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-650 ADEMPIERE__M_INVENTORYLINE

How `silver_ADEMPIERE.M_INVENTORYLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-650 |
| Input | `bronze_idem_ADEMPIERE.M_INVENTORYLINE` (from [ADEMPIERE.M_INVENTORYLINE](../../source/data-model/m/m_inventoryline.md)) |
| Output | `silver_ADEMPIERE.M_INVENTORYLINE` — [model page](../../target/silver/tables/adempiere__m_inventoryline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_INVENTORYLINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `M_INVENTORYLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_INVENTORY_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `LINE`, `QTYBOOK` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2041 | `silver_ADEMPIERE.M_INVENTORYLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `INVENTORYTYPE`, `ISACTIVE`, `M_INVENTORYLINE_ID`, `M_INVENTORY_ID`, `M_PRODUCT_ID`, `PROCESSED`, `QTYBOOK`, `QTYCOUNT`, `QTYCSV`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2884 | `silver_ADEMPIERE.M_INVENTORYLINE` has one row per `M_INVENTORYLINE_ID`. | unique: not run |
| CON-407 | `ADEMPIERE__M_INVENTORYLINE`.`INVENTORYTYPE`: accepted values `C` Charge Account, `D` Inventory Difference (from application code). | accepted values `C` Charge Account, `D` Inventory Difference: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__M_INVENTORYLINE`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID" on `C_CHARGE_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_INVENTORY_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `REVERSALLINE_ID` (CON-5645 to CON-5650; tests: not run 6).

## Error handling

- No row is dropped by a filter.
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_INVENTORYLINE` — [model page](../../target/silver/tables/adempiere__m_inventoryline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_inventoryline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
