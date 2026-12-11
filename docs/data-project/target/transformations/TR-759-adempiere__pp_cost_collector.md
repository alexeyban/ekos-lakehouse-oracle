---
title: "TR-759 ADEMPIERE__PP_COST_COLLECTOR"
order: 1158
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.97451c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-759 ADEMPIERE__PP_COST_COLLECTOR

|  |  |
|---|---|
| ID | TR-759 |
| Input | `bronze_idem_ADEMPIERE.PP_COST_COLLECTOR` (from [ADEMPIERE.PP_COST_COLLECTOR](../../source/tables/adempiere.pp_cost_collector.md)) |
| Output | `silver_ADEMPIERE.PP_COST_COLLECTOR` — [model page](../../target/silver/tables/adempiere__pp_cost_collector.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_COST_COLLECTOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_COST_COLLECTOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_COST_COLLECTOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISBATCHTIME` = computed as `CASE "ISBATCHTIME" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISSUBCONTRACTING` = computed as `CASE "ISSUBCONTRACTING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
16. (result) Pass through `M_PRODUCT_ID`, `AD_ORGTRX_ID`, `AD_ORG_ID`, `AD_USER_ID`, `C_ACTIVITY_ID`, `C_CAMPAIGN_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_PROJECT_ID`, `C_UOM_ID`, `CREATED`, `CREATEDBY` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-475 | `ADEMPIERE__PP_COST_COLLECTOR`.`COSTCOLLECTORTYPE`: accepted_values ['100', '110', '120', '130', '140', '150', '160'] (from application code). | accepted_values ['100', '110', '120', '130', '140', '150', '160']: not run |
| BR-476 | `ADEMPIERE__PP_COST_COLLECTOR`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-477 | `ADEMPIERE__PP_COST_COLLECTOR`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| CON-1609 | `silver_ADEMPIERE.PP_COST_COLLECTOR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COSTCOLLECTORTYPE`, `CREATED`, `CREATEDBY`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `DATEACCT`, `DOCUMENTNO`, `ISACTIVE`, `MOVEMENTDATE`, `MOVEMENTQTY`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `POSTED`, `PP_COST_COLLECTOR_ID`, `PP_ORDER_ID`, `PROCESSED`, `S_RESOURCE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-2452 | `silver_ADEMPIERE.PP_COST_COLLECTOR` has one row per `PP_COST_COLLECTOR_ID`. | unique: not run |
| CON-5593 | `ADEMPIERE__PP_COST_COLLECTOR`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5594 | `ADEMPIERE__PP_COST_COLLECTOR`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5595 | `ADEMPIERE__PP_COST_COLLECTOR`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5596 | `ADEMPIERE__PP_COST_COLLECTOR`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-5597 | `ADEMPIERE__PP_COST_COLLECTOR`.`C_DOCTYPETARGET_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-5598 | `ADEMPIERE__PP_COST_COLLECTOR`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-5599 | `ADEMPIERE__PP_COST_COLLECTOR`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-5600 | `ADEMPIERE__PP_COST_COLLECTOR`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5601 | `ADEMPIERE__PP_COST_COLLECTOR`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5602 | `ADEMPIERE__PP_COST_COLLECTOR`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5603 | `ADEMPIERE__PP_COST_COLLECTOR`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5604 | `ADEMPIERE__PP_COST_COLLECTOR`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5605 | `ADEMPIERE__PP_COST_COLLECTOR`.`PP_ORDER_BOMLINE_ID` references ADEMPIERE__PP_ORDER_BOMLINE."PP_ORDER_BOMLINE_ID". | relationships → ADEMPIERE__PP_ORDER_BOMLINE."PP_ORDER_BOMLINE_ID": not run |
| CON-5606 | `ADEMPIERE__PP_COST_COLLECTOR`.`PP_ORDER_ID` references ADEMPIERE__PP_ORDER."PP_ORDER_ID". | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID": not run |
| CON-5607 | `ADEMPIERE__PP_COST_COLLECTOR`.`PP_ORDER_NODE_ID` references ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID". | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID": not run |
| CON-5608 | `ADEMPIERE__PP_COST_COLLECTOR`.`PP_ORDER_WORKFLOW_ID` references ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID". | relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID": not run |
| CON-5609 | `ADEMPIERE__PP_COST_COLLECTOR`.`REVERSAL_ID` references ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID". | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID": not run |
| CON-5610 | `ADEMPIERE__PP_COST_COLLECTOR`.`S_RESOURCE_ID` references ADEMPIERE__S_RESOURCE."S_RESOURCE_ID". | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID": not run |
| CON-5611 | `ADEMPIERE__PP_COST_COLLECTOR`.`USER1_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5612 | `ADEMPIERE__PP_COST_COLLECTOR`.`USER2_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_COST_COLLECTOR_ID; rows deleted in the source (tombstones).
- 43 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_COST_COLLECTOR` — [model page](../../target/silver/tables/adempiere__pp_cost_collector.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pp_cost_collector-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
