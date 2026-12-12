---
title: "TR-759 ADEMPIERE__PP_COST_COLLECTOR"
order: 1158
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.96e104
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-759 ADEMPIERE__PP_COST_COLLECTOR

How `silver_ADEMPIERE.PP_COST_COLLECTOR` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-759 |
| Input | `bronze_idem_ADEMPIERE.PP_COST_COLLECTOR` (from [ADEMPIERE.PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md)) |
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
9. 6 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISBATCHTIME`, `POSTED`, `PROCESSED`, `PROCESSING`, `ISSUBCONTRACTING`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_PRODUCT_ID`, `AD_ORGTRX_ID`, `AD_ORG_ID`, `AD_USER_ID`, `C_ACTIVITY_ID`, `C_CAMPAIGN_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_PROJECT_ID`, `C_UOM_ID`, `CREATED`, `CREATEDBY` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2150 | `silver_ADEMPIERE.PP_COST_COLLECTOR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COSTCOLLECTORTYPE`, `CREATED`, `CREATEDBY`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `DATEACCT`, `DOCUMENTNO`, `ISACTIVE`, `MOVEMENTDATE`, `MOVEMENTQTY`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `POSTED`, `PP_COST_COLLECTOR_ID`, `PP_ORDER_ID`, `PROCESSED`, `S_RESOURCE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-2993 | `silver_ADEMPIERE.PP_COST_COLLECTOR` has one row per `PP_COST_COLLECTOR_ID`. | unique: not run |
| CON-475 | `ADEMPIERE__PP_COST_COLLECTOR`.`COSTCOLLECTORTYPE`: accepted values `100` Material Receipt, `110` Component Issue, `120` Usage Variance, `130` Method Change Variance, `140` Rate Variance, `150` Mix Variance, `160` Activity Control (from application code). | accepted values `100` Material Receipt, `110` Component Issue, `120` Usage Variance, `130` Method Change Variance, `140` Rate Variance, `150` Mix Variance, `160` Activity Control: not run |
| CON-476 | `ADEMPIERE__PP_COST_COLLECTOR`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-477 | `ADEMPIERE__PP_COST_COLLECTOR`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |

- **20 foreign key rules** of one kind, like `ADEMPIERE__PP_COST_COLLECTOR`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_USER_ID`, `C_ACTIVITY_ID`, `C_CAMPAIGN_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_PROJECT_ID`, `C_UOM_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `PP_ORDER_BOMLINE_ID`, `PP_ORDER_ID`, `PP_ORDER_NODE_ID`, `PP_ORDER_WORKFLOW_ID`, `REVERSAL_ID`, `S_RESOURCE_ID`, `USER1_ID`, `USER2_ID` (CON-6134 to CON-6153; tests: not run 20).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_COST_COLLECTOR_ID; rows deleted in the source (tombstones).
- 43 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_COST_COLLECTOR` — [model page](../../target/silver/tables/adempiere__pp_cost_collector.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_cost_collector-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
