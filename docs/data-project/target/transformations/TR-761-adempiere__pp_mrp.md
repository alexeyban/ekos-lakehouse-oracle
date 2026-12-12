---
title: "TR-761 ADEMPIERE__PP_MRP"
order: 1160
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6c8793
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-761 ADEMPIERE__PP_MRP

How `silver_ADEMPIERE.PP_MRP` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-761 |
| Input | `bronze_idem_ADEMPIERE.PP_MRP` (from [ADEMPIERE.PP_MRP](../../source/data-model/pp/pp_mrp.md)) |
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
| CON-2152 | `silver_ADEMPIERE.PP_MRP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DATEORDERED`, `DATEPROMISED`, `ISACTIVE`, `M_WAREHOUSE_ID`, `PP_MRP_ID`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (12 columns): not run 12 |
| CON-2995 | `silver_ADEMPIERE.PP_MRP` has one row per `PP_MRP_ID`. | unique: not run |
| CON-478 | `ADEMPIERE__PP_MRP`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-479 | `ADEMPIERE__PP_MRP`.`ORDERTYPE`: accepted values `DOO` Distribution Order, `FCT` Forecast, `MOP` Manufacturing Order, `POO` Purchase Order, `POR` Material Requisition, `SOO` Sales Order, `STK` Safety Stock (from application code). | accepted values `DOO` Distribution Order, `FCT` Forecast, `MOP` Manufacturing Order, `POO` Purchase Order, `POR` Material Requisition, `SOO` Sales Order, `STK` Safety Stock: not run |
| CON-480 | `ADEMPIERE__PP_MRP`.`TYPEMRP`: accepted values `D` Demand, `S` Supply (from application code). | accepted values `D` Demand, `S` Supply: not run |

- **15 foreign key rules** of one kind, like `ADEMPIERE__PP_MRP`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" on `C_BPARTNER_ID`, `C_ORDERLINE_ID`, `C_ORDER_ID`, `DD_ORDERLINE_ID`, `DD_ORDER_ID`, `M_FORECASTLINE_ID`, `M_FORECAST_ID`, `M_PRODUCT_ID`, `M_REQUISITIONLINE_ID`, `M_REQUISITION_ID`, `M_WAREHOUSE_ID`, `PLANNER_ID`, `PP_ORDER_BOMLINE_ID`, `PP_ORDER_ID`, `S_RESOURCE_ID` (CON-6156 to CON-6170; tests: not run 15).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_MRP_ID; rows deleted in the source (tombstones).
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_MRP` — [model page](../../target/silver/tables/adempiere__pp_mrp.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_mrp-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
