---
title: "TR-762 ADEMPIERE__PP_ORDER"
order: 1161
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.62d0b0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-762 ADEMPIERE__PP_ORDER

How `silver_ADEMPIERE.PP_ORDER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-762 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER` (from [ADEMPIERE.PP_ORDER](../../source/data-model/pp/pp_order.md)) |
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
9. 9 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISAPPROVED`, `ISPRINTED`, `ISQTYPERCENTAGE`, `ISSOTRX`, `ISSELECTED`, `POSTED`, `PROCESSED`, `PROCESSING`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `DOCUMENTNO`, `S_RESOURCE_ID`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `ASSAY`, `C_ACTIVITY_ID`, `C_CAMPAIGN_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_ORDERLINE_ID`, `C_PROJECT_ID`, `C_UOM_ID` and 45 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2153 | `silver_ADEMPIERE.PP_ORDER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPETARGET_ID`, `C_UOM_ID`, `DATEORDERED`, `DATEPROMISED`, `DATESTARTSCHEDULE`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `ISPRINTED`, `ISSELECTED`, `ISSOTRX`, `LINE`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `PP_ORDER_ID`, `PP_PRODUCT_BOM_ID`, `PRIORITYRULE`, `PROCESSED`, `QTYDELIVERED`, `QTYORDERED`, `QTYREJECT`, `QTYSCRAP`, `S_RESOURCE_ID`, `UPDATED`, `UPDATEDBY`, `YIELD` never NULL. | not_null (33 columns): not run 33 |
| CON-2996 | `silver_ADEMPIERE.PP_ORDER` has one row per `PP_ORDER_ID`. | unique: not run |
| CON-481 | `ADEMPIERE__PP_ORDER`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-482 | `ADEMPIERE__PP_ORDER`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-483 | `ADEMPIERE__PP_ORDER`.`PRIORITYRULE`: accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor (from application code). | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor: not run |

- **17 foreign key rules** of one kind, like `ADEMPIERE__PP_ORDER`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_WORKFLOW_ID`, `C_ACTIVITY_ID`, `C_CAMPAIGN_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_ORDERLINE_ID`, `C_PROJECT_ID`, `C_UOM_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `PLANNER_ID`, `PP_PRODUCT_BOM_ID`, `S_RESOURCE_ID`, `USER1_ID`, `USER2_ID` (CON-6171 to CON-6187; tests: not run 17).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_ID; rows deleted in the source (tombstones).
- 51 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_ORDER` — [model page](../../target/silver/tables/adempiere__pp_order.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_order-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
