---
title: "TR-762 ADEMPIERE__PP_ORDER"
order: 1161
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e156ba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-762 ADEMPIERE__PP_ORDER

|  |  |
|---|---|
| ID | TR-762 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER` (from [ADEMPIERE.PP_ORDER](../../source/tables/adempiere.pp_order.md)) |
| Output | `silver_ADEMPIERE.PP_ORDER` — [model page](../../target/silver/tables/adempiere__pp_order.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_ORDER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_ORDER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_ORDER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISQTYPERCENTAGE` = computed as `CASE "ISQTYPERCENTAGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISSELECTED` = computed as `CASE "ISSELECTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
19. (result) Pass through `DOCUMENTNO`, `S_RESOURCE_ID`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `ASSAY`, `C_ACTIVITY_ID`, `C_CAMPAIGN_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_ORDERLINE_ID`, `C_PROJECT_ID`, `C_UOM_ID` and 45 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-481 | `ADEMPIERE__PP_ORDER`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-482 | `ADEMPIERE__PP_ORDER`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-483 | `ADEMPIERE__PP_ORDER`.`PRIORITYRULE`: accepted_values ['1', '3', '5', '7', '9'] (from application code). | accepted_values ['1', '3', '5', '7', '9']: not run |
| CON-1612 | `silver_ADEMPIERE.PP_ORDER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPETARGET_ID`, `C_UOM_ID`, `DATEORDERED`, `DATEPROMISED`, `DATESTARTSCHEDULE`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `ISPRINTED`, `ISSELECTED`, `ISSOTRX`, `LINE`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `PP_ORDER_ID`, `PP_PRODUCT_BOM_ID`, `PRIORITYRULE`, `PROCESSED`, `QTYDELIVERED`, `QTYORDERED`, `QTYREJECT`, `QTYSCRAP`, `S_RESOURCE_ID`, `UPDATED`, `UPDATEDBY`, `YIELD` never NULL. | not_null (33 columns): not run 33 |
| CON-2455 | `silver_ADEMPIERE.PP_ORDER` has one row per `PP_ORDER_ID`. | unique: not run |
| CON-5630 | `ADEMPIERE__PP_ORDER`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5631 | `ADEMPIERE__PP_ORDER`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |
| CON-5632 | `ADEMPIERE__PP_ORDER`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5633 | `ADEMPIERE__PP_ORDER`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-5634 | `ADEMPIERE__PP_ORDER`.`C_DOCTYPETARGET_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-5635 | `ADEMPIERE__PP_ORDER`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-5636 | `ADEMPIERE__PP_ORDER`.`C_ORDERLINE_ID` references ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID". | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID": not run |
| CON-5637 | `ADEMPIERE__PP_ORDER`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-5638 | `ADEMPIERE__PP_ORDER`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5639 | `ADEMPIERE__PP_ORDER`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5640 | `ADEMPIERE__PP_ORDER`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5641 | `ADEMPIERE__PP_ORDER`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5642 | `ADEMPIERE__PP_ORDER`.`PLANNER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5643 | `ADEMPIERE__PP_ORDER`.`PP_PRODUCT_BOM_ID` references ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID". | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID": not run |
| CON-5644 | `ADEMPIERE__PP_ORDER`.`S_RESOURCE_ID` references ADEMPIERE__S_RESOURCE."S_RESOURCE_ID". | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID": not run |
| CON-5645 | `ADEMPIERE__PP_ORDER`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5646 | `ADEMPIERE__PP_ORDER`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_ID; rows deleted in the source (tombstones).
- 51 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_ORDER` — [model page](../../target/silver/tables/adempiere__pp_order.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pp_order-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
