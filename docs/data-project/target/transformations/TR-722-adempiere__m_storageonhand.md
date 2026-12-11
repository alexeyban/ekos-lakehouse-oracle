---
title: "TR-722 ADEMPIERE__M_STORAGEONHAND"
order: 1121
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.408d6e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-722 ADEMPIERE__M_STORAGEONHAND

|  |  |
|---|---|
| ID | TR-722 |
| Input | `bronze_idem_ADEMPIERE.M_STORAGEONHAND` (from [ADEMPIERE.M_STORAGEONHAND](../../source/tables/adempiere.m_storageonhand.md)) |
| Output | `silver_ADEMPIERE.M_STORAGEONHAND` — [model page](../../target/silver/tables/adempiere__m_storageonhand.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_STORAGEONHAND`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DATELASTINVENTORY`, `M_ATTRIBUTESETINSTANCE_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `QTYONHAND`, `UPDATED`, `UPDATEDBY`, `M_STORAGEONHAND_UU` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1572 | `silver_ADEMPIERE.M_STORAGEONHAND`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DATEMATERIALPOLICY`, `ISACTIVE`, `M_ATTRIBUTESETINSTANCE_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `QTYONHAND`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2415 | `silver_ADEMPIERE.M_STORAGEONHAND` has one row per `M_PRODUCT_ID`, `M_LOCATOR_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `DATEMATERIALPOLICY`. | unique combination (M_PRODUCT_ID, M_LOCATOR_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY): not run |
| CON-5429 | `ADEMPIERE__M_STORAGEONHAND`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5430 | `ADEMPIERE__M_STORAGEONHAND`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5431 | `ADEMPIERE__M_STORAGEONHAND`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- No row is dropped by a filter.
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_STORAGEONHAND` — [model page](../../target/silver/tables/adempiere__m_storageonhand.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_storageonhand-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
