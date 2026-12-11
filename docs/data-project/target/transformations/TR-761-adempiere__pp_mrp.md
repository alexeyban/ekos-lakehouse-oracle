---
title: "TR-761 ADEMPIERE__PP_MRP"
order: 1160
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3173ee
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-761 ADEMPIERE__PP_MRP

|  |  |
|---|---|
| ID | TR-761 |
| Input | `bronze_idem_ADEMPIERE.PP_MRP` (from [ADEMPIERE.PP_MRP](../../source/tables/adempiere.pp_mrp.md)) |
| Output | `silver_ADEMPIERE.PP_MRP` — [model page](../../target/silver/tables/adempiere__pp_mrp.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_MRP`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_MRP_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_MRP_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAVAILABLE` = computed as `CASE "ISAVAILABLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `NAME`, `AD_ORG_ID`, `C_BPARTNER_ID`, `C_ORDERLINE_ID`, `C_ORDER_ID`, `CREATED`, `CREATEDBY`, `DATECONFIRM`, `DATEFINISHSCHEDULE`, `DATEORDERED`, `DATEPROMISED`, `DATESIMULATION` and 27 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-478 | `ADEMPIERE__PP_MRP`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-479 | `ADEMPIERE__PP_MRP`.`ORDERTYPE`: accepted_values ['DOO', 'FCT', 'MOP', 'POO', 'POR', 'SOO', 'STK'] (from application code). | accepted_values ['DOO', 'FCT', 'MOP', 'POO', 'POR', 'SOO', 'STK']: not run |
| BR-480 | `ADEMPIERE__PP_MRP`.`TYPEMRP`: accepted_values ['D', 'S'] (from application code). | accepted_values ['D', 'S']: not run |
| CON-1611 | `silver_ADEMPIERE.PP_MRP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DATEORDERED`, `DATEPROMISED`, `ISACTIVE`, `M_WAREHOUSE_ID`, `PP_MRP_ID`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (12 columns): not run 12 |
| CON-2454 | `silver_ADEMPIERE.PP_MRP` has one row per `PP_MRP_ID`. | unique: not run |
| CON-5615 | `ADEMPIERE__PP_MRP`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5616 | `ADEMPIERE__PP_MRP`.`C_ORDERLINE_ID` references ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID". | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID": not run |
| CON-5617 | `ADEMPIERE__PP_MRP`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-5618 | `ADEMPIERE__PP_MRP`.`DD_ORDERLINE_ID` references ADEMPIERE__DD_ORDERLINE."DD_ORDERLINE_ID". | relationships → ADEMPIERE__DD_ORDERLINE."DD_ORDERLINE_ID": not run |
| CON-5619 | `ADEMPIERE__PP_MRP`.`DD_ORDER_ID` references ADEMPIERE__DD_ORDER."DD_ORDER_ID". | relationships → ADEMPIERE__DD_ORDER."DD_ORDER_ID": not run |
| CON-5620 | `ADEMPIERE__PP_MRP`.`M_FORECASTLINE_ID` references ADEMPIERE__M_FORECASTLINE."M_FORECASTLINE_ID". | relationships → ADEMPIERE__M_FORECASTLINE."M_FORECASTLINE_ID": not run |
| CON-5621 | `ADEMPIERE__PP_MRP`.`M_FORECAST_ID` references ADEMPIERE__M_FORECAST."M_FORECAST_ID". | relationships → ADEMPIERE__M_FORECAST."M_FORECAST_ID": not run |
| CON-5622 | `ADEMPIERE__PP_MRP`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5623 | `ADEMPIERE__PP_MRP`.`M_REQUISITIONLINE_ID` references ADEMPIERE__M_REQUISITIONLINE."M_REQUISITIONLINE_ID". | relationships → ADEMPIERE__M_REQUISITIONLINE."M_REQUISITIONLINE_ID": not run |
| CON-5624 | `ADEMPIERE__PP_MRP`.`M_REQUISITION_ID` references ADEMPIERE__M_REQUISITION."M_REQUISITION_ID". | relationships → ADEMPIERE__M_REQUISITION."M_REQUISITION_ID": not run |
| CON-5625 | `ADEMPIERE__PP_MRP`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5626 | `ADEMPIERE__PP_MRP`.`PLANNER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5627 | `ADEMPIERE__PP_MRP`.`PP_ORDER_BOMLINE_ID` references ADEMPIERE__PP_ORDER_BOMLINE."PP_ORDER_BOMLINE_ID". | relationships → ADEMPIERE__PP_ORDER_BOMLINE."PP_ORDER_BOMLINE_ID": not run |
| CON-5628 | `ADEMPIERE__PP_MRP`.`PP_ORDER_ID` references ADEMPIERE__PP_ORDER."PP_ORDER_ID". | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID": not run |
| CON-5629 | `ADEMPIERE__PP_MRP`.`S_RESOURCE_ID` references ADEMPIERE__S_RESOURCE."S_RESOURCE_ID". | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_MRP_ID; rows deleted in the source (tombstones).
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_MRP` — [model page](../../target/silver/tables/adempiere__pp_mrp.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pp_mrp-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
