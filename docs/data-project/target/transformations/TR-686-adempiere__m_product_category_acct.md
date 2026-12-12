---
title: "TR-686 ADEMPIERE__M_PRODUCT_CATEGORY_ACCT"
order: 1085
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ae6108
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-686 ADEMPIERE__M_PRODUCT_CATEGORY_ACCT

How `silver_ADEMPIERE.M_PRODUCT_CATEGORY_ACCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-686 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCT_CATEGORY_ACCT` (from [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/data-model/m/m_product_category_acct.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCT_CATEGORY_ACCT` — [model page](../../target/silver/tables/adempiere__m_product_category_acct.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCT_CATEGORY_ACCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `M_PRODUCT_CATEGORY_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `P_REVENUE_ACCT`, `P_EXPENSE_ACCT`, `P_ASSET_ACCT`, `P_COGS_ACCT` and 23 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2077 | `silver_ADEMPIERE.M_PRODUCT_CATEGORY_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `ISACTIVE`, `M_PRODUCT_CATEGORY_ID`, `P_ASSET_ACCT`, `P_COGS_ACCT`, `P_EXPENSE_ACCT`, `P_INVOICEPRICEVARIANCE_ACCT`, `P_PURCHASEPRICEVARIANCE_ACCT`, `P_REVENUE_ACCT`, `P_TRADEDISCOUNTGRANT_ACCT`, `P_TRADEDISCOUNTREC_ACCT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2920 | `silver_ADEMPIERE.M_PRODUCT_CATEGORY_ACCT` has one row per `M_PRODUCT_CATEGORY_ID`, `C_ACCTSCHEMA_ID`. | unique combination (M_PRODUCT_CATEGORY_ID, C_ACCTSCHEMA_ID): not run |
| CON-425 | `ADEMPIERE__M_PRODUCT_CATEGORY_ACCT`.`COSTINGLEVEL`: accepted values `B` Batch/Lot, `C` Client, `O` Organization (from application code). | accepted values `B` Batch/Lot, `C` Client, `O` Organization: not run |
| CON-426 | `ADEMPIERE__M_PRODUCT_CATEGORY_ACCT`.`COSTINGMETHOD`: accepted values `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, `S` Standard Costing, `U` User Defined, `i` Last Invoice, `p` Last PO Price, `x` _ (from application code). | accepted values `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, `S` Standard Costing, `U` User Defined, `i` Last Invoice, `p` Last PO Price, `x` _: not run |

- **26 foreign key rules** of one kind, like `ADEMPIERE__M_PRODUCT_CATEGORY_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" on `C_ACCTSCHEMA_ID`, `M_PRODUCT_CATEGORY_ID`, `P_ASSET_ACCT`, `P_AVERAGECOSTVARIANCE_ACCT`, `P_BURDEN_ACCT`, `P_COGS_ACCT`, `P_COSTADJUSTMENT_ACCT`, `P_COSTOFPRODUCTION_ACCT`, `P_EXPENSE_ACCT`, `P_FLOORSTOCK_ACCT`, `P_INVENTORYCLEARING_ACCT`, `P_INVOICEPRICEVARIANCE_ACCT`, `P_LABOR_ACCT`, `P_LANDEDCOSTCLEARING_ACCT`, `P_METHODCHANGEVARIANCE_ACCT`, `P_MIXVARIANCE_ACCT`, `P_OUTSIDEPROCESSING_ACCT`, `P_OVERHEAD_ACCT`, `P_PURCHASEPRICEVARIANCE_ACCT`, `P_RATEVARIANCE_ACCT`, `P_REVENUE_ACCT`, `P_SCRAP_ACCT`, `P_TRADEDISCOUNTGRANT_ACCT`, `P_TRADEDISCOUNTREC_ACCT`, `P_USAGEVARIANCE_ACCT`, `P_WIP_ACCT` (CON-5832 to CON-5857; tests: not run 26).

## Error handling

- No row is dropped by a filter.
- 44 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_PRODUCT_CATEGORY_ACCT` — [model page](../../target/silver/tables/adempiere__m_product_category_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_product_category_acct-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
