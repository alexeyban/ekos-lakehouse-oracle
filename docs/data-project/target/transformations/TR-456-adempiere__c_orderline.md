---
title: "TR-456 ADEMPIERE__C_ORDERLINE"
order: 855
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.45351a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-456 ADEMPIERE__C_ORDERLINE

|  |  |
|---|---|
| ID | TR-456 |
| Input | `bronze_idem_ADEMPIERE.C_ORDERLINE` (from [ADEMPIERE.C_ORDERLINE](../../source/tables/adempiere.c_orderline.md)) |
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
| CON-1308 | `silver_ADEMPIERE.C_ORDERLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `C_ORDERLINE_ID`, `C_ORDER_ID`, `C_TAX_ID`, `C_UOM_ID`, `DATEORDERED`, `FREIGHTAMT`, `ISACTIVE`, `ISDESCRIPTION`, `LINE`, `LINENETAMT`, `M_WAREHOUSE_ID`, `PRICEACTUAL`, `PRICEENTERED`, `PRICELIMIT`, `PRICELIST`, `PROCESSED`, `QTYDELIVERED`, `QTYENTERED`, `QTYINVOICED`, `QTYLOSTSALES`, `QTYORDERED`, `QTYRESERVED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (29 columns): not run 29 |
| CON-2152 | `silver_ADEMPIERE.C_ORDERLINE` has one row per `C_ORDERLINE_ID`. | unique: not run |
| CON-4282 | `ADEMPIERE__C_ORDERLINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4283 | `ADEMPIERE__C_ORDERLINE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4284 | `ADEMPIERE__C_ORDERLINE`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4285 | `ADEMPIERE__C_ORDERLINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4286 | `ADEMPIERE__C_ORDERLINE`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4287 | `ADEMPIERE__C_ORDERLINE`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4288 | `ADEMPIERE__C_ORDERLINE`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-4289 | `ADEMPIERE__C_ORDERLINE`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4290 | `ADEMPIERE__C_ORDERLINE`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4291 | `ADEMPIERE__C_ORDERLINE`.`C_PROJECTPHASE_ID` references ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID". | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID": not run |
| CON-4292 | `ADEMPIERE__C_ORDERLINE`.`C_PROJECTTASK_ID` references ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID". | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID": not run |
| CON-4293 | `ADEMPIERE__C_ORDERLINE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4294 | `ADEMPIERE__C_ORDERLINE`.`C_TAX_ID` references ADEMPIERE__C_TAX."C_TAX_ID". | relationships → ADEMPIERE__C_TAX."C_TAX_ID": not run |
| CON-4295 | `ADEMPIERE__C_ORDERLINE`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-4296 | `ADEMPIERE__C_ORDERLINE`.`LINK_ORDERLINE_ID` references ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID". | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID": not run |
| CON-4297 | `ADEMPIERE__C_ORDERLINE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-4298 | `ADEMPIERE__C_ORDERLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4299 | `ADEMPIERE__C_ORDERLINE`.`M_PROMOTION_ID` references ADEMPIERE__M_PROMOTION."M_PROMOTION_ID". | relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID": not run |
| CON-4300 | `ADEMPIERE__C_ORDERLINE`.`M_SHIPPER_ID` references ADEMPIERE__M_SHIPPER."M_SHIPPER_ID". | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID": not run |
| CON-4301 | `ADEMPIERE__C_ORDERLINE`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-4302 | `ADEMPIERE__C_ORDERLINE`.`PP_COST_COLLECTOR_ID` references ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID". | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID": not run |
| CON-4303 | `ADEMPIERE__C_ORDERLINE`.`REF_ORDERLINE_ID` references ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID". | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID": not run |
| CON-4304 | `ADEMPIERE__C_ORDERLINE`.`S_RESOURCEASSIGNMENT_ID` references ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID". | relationships → ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID": not run |
| CON-4305 | `ADEMPIERE__C_ORDERLINE`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4306 | `ADEMPIERE__C_ORDERLINE`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 55 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ORDERLINE` — [model page](../../target/silver/tables/adempiere__c_orderline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_orderline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
