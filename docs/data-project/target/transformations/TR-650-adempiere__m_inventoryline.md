---
title: "TR-650 ADEMPIERE__M_INVENTORYLINE"
order: 1049
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7170e7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-650 ADEMPIERE__M_INVENTORYLINE

|  |  |
|---|---|
| ID | TR-650 |
| Input | `bronze_idem_ADEMPIERE.M_INVENTORYLINE` (from [ADEMPIERE.M_INVENTORYLINE](../../source/tables/adempiere.m_inventoryline.md)) |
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
| BR-407 | `ADEMPIERE__M_INVENTORYLINE`.`INVENTORYTYPE`: accepted_values ['C', 'D'] (from application code). | accepted_values ['C', 'D']: not run |
| CON-1500 | `silver_ADEMPIERE.M_INVENTORYLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `INVENTORYTYPE`, `ISACTIVE`, `M_INVENTORYLINE_ID`, `M_INVENTORY_ID`, `M_PRODUCT_ID`, `PROCESSED`, `QTYBOOK`, `QTYCOUNT`, `QTYCSV`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2343 | `silver_ADEMPIERE.M_INVENTORYLINE` has one row per `M_INVENTORYLINE_ID`. | unique: not run |
| CON-5104 | `ADEMPIERE__M_INVENTORYLINE`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-5105 | `ADEMPIERE__M_INVENTORYLINE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5106 | `ADEMPIERE__M_INVENTORYLINE`.`M_INVENTORY_ID` references ADEMPIERE__M_INVENTORY."M_INVENTORY_ID". | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID": not run |
| CON-5107 | `ADEMPIERE__M_INVENTORYLINE`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5108 | `ADEMPIERE__M_INVENTORYLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5109 | `ADEMPIERE__M_INVENTORYLINE`.`REVERSALLINE_ID` references ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID". | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_INVENTORYLINE` — [model page](../../target/silver/tables/adempiere__m_inventoryline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_inventoryline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
