---
title: "TR-688 ADEMPIERE__M_PRODUCT_PO"
order: 1087
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3f26d6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-688 ADEMPIERE__M_PRODUCT_PO

|  |  |
|---|---|
| ID | TR-688 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCT_PO` (from [ADEMPIERE.M_PRODUCT_PO](../../source/tables/adempiere.m_product_po.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCT_PO` — [model page](../../target/silver/tables/adempiere__m_product_po.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCT_PO`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISCURRENTVENDOR` = computed as `CASE "ISCURRENTVENDOR" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `DISCONTINUED` = computed as `CASE "DISCONTINUED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `M_PRODUCT_ID`, `C_BPARTNER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_UOM_ID`, `C_CURRENCY_ID`, `PRICELIST`, `PRICEPO` and 17 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1538 | `silver_ADEMPIERE.M_PRODUCT_PO`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `ISACTIVE`, `ISCURRENTVENDOR`, `M_PRODUCT_ID`, `UPDATED`, `UPDATEDBY`, `VENDORPRODUCTNO` never NULL. | not_null (11 columns): not run 11 |
| CON-2381 | `silver_ADEMPIERE.M_PRODUCT_PO` has one row per `M_PRODUCT_ID`, `C_BPARTNER_ID`. | unique combination (M_PRODUCT_ID, C_BPARTNER_ID): not run |
| CON-5323 | `ADEMPIERE__M_PRODUCT_PO`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-5324 | `ADEMPIERE__M_PRODUCT_PO`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5325 | `ADEMPIERE__M_PRODUCT_PO`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5326 | `ADEMPIERE__M_PRODUCT_PO`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-5327 | `ADEMPIERE__M_PRODUCT_PO`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5328 | `ADEMPIERE__M_PRODUCT_PO`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- No row is dropped by a filter.
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PRODUCT_PO` — [model page](../../target/silver/tables/adempiere__m_product_po.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_product_po-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
