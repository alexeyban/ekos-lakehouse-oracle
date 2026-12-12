---
title: "TR-456 ADEMPIERE__C_ORDERLINE"
order: 855
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.c009b2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-456 ADEMPIERE__C_ORDERLINE

How `silver_ADEMPIERE.C_ORDERLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-456 |
| Input | `bronze_idem_ADEMPIERE.C_ORDERLINE` (from [ADEMPIERE.C_ORDERLINE](../../source/data-model/c/c_orderline.md)) |
| Output | `silver_ADEMPIERE.C_ORDERLINE` — [model page](../../target/silver/tables/adempiere__c_orderline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ORDERLINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISDESCRIPTION` = computed as `CASE "ISDESCRIPTION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `C_ORDERLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_ORDER_ID`, `LINE`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `DATEORDERED` and 44 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1849 | `silver_ADEMPIERE.C_ORDERLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `C_ORDERLINE_ID`, `C_ORDER_ID`, `C_TAX_ID`, `C_UOM_ID`, `DATEORDERED`, `FREIGHTAMT`, `ISACTIVE`, `ISDESCRIPTION`, `LINE`, `LINENETAMT`, `M_WAREHOUSE_ID`, `PRICEACTUAL`, `PRICEENTERED`, `PRICELIMIT`, `PRICELIST`, `PROCESSED`, `QTYDELIVERED`, `QTYENTERED`, `QTYINVOICED`, `QTYLOSTSALES`, `QTYORDERED`, `QTYRESERVED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (29 columns): not run 29 |
| CON-2693 | `silver_ADEMPIERE.C_ORDERLINE` has one row per `C_ORDERLINE_ID`. | unique: not run |

- **25 foreign key rules** of one kind, like `ADEMPIERE__C_ORDERLINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_ORG_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CAMPAIGN_ID`, `C_CHARGE_ID`, `C_CURRENCY_ID`, `C_ORDER_ID`, `C_PROJECTPHASE_ID`, `C_PROJECTTASK_ID`, `C_PROJECT_ID`, `C_TAX_ID`, `C_UOM_ID`, `LINK_ORDERLINE_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_PRODUCT_ID`, `M_PROMOTION_ID`, `M_SHIPPER_ID`, `M_WAREHOUSE_ID`, `PP_COST_COLLECTOR_ID`, `REF_ORDERLINE_ID`, `S_RESOURCEASSIGNMENT_ID`, `USER1_ID`, `USER2_ID` (CON-4823 to CON-4847; tests: not run 25).

## Error handling

- No row is dropped by a filter.
- 55 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ORDERLINE` — [model page](../../target/silver/tables/adempiere__c_orderline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_orderline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
