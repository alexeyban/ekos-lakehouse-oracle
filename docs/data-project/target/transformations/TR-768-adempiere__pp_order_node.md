---
title: "TR-768 ADEMPIERE__PP_ORDER_NODE"
order: 1167
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a3b61a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-768 ADEMPIERE__PP_ORDER_NODE

How `silver_ADEMPIERE.PP_ORDER_NODE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-768 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER_NODE` (from [ADEMPIERE.PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md)) |
| Output | `silver_ADEMPIERE.PP_ORDER_NODE` — [model page](../../target/silver/tables/adempiere__pp_order_node.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_ORDER_NODE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_ORDER_NODE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_ORDER_NODE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCENTRALLYMAINTAINED` = computed as `CASE "ISCENTRALLYMAINTAINED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISMILESTONE` = computed as `CASE "ISMILESTONE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISSUBCONTRACTING` = computed as `CASE "ISSUBCONTRACTING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `NAME`, `AD_COLUMN_ID`, `AD_FORM_ID`, `AD_IMAGE_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_TASK_ID`, `AD_WF_BLOCK_ID`, `AD_WF_NODE_ID`, `AD_WF_RESPONSIBLE_ID`, `AD_WINDOW_ID`, `AD_WORKFLOW_ID` and 54 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2159 | `silver_ADEMPIERE.PP_ORDER_NODE`: `ACTION`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_NODE_ID`, `AD_WORKFLOW_ID`, `COST`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISCENTRALLYMAINTAINED`, `JOINELEMENT`, `LIMIT`, `NAME`, `PP_ORDER_ID`, `PP_ORDER_NODE_ID`, `PP_ORDER_WORKFLOW_ID`, `PRIORITY`, `SPLITELEMENT`, `UPDATED`, `UPDATEDBY`, `VALUE`, `WAITINGTIME`, `WORKINGTIME`, `XPOSITION`, `YPOSITION` never NULL. | not_null (26 columns): not run 26 |
| CON-3002 | `silver_ADEMPIERE.PP_ORDER_NODE` has one row per `PP_ORDER_NODE_ID`. | unique: not run |
| CON-489 | `ADEMPIERE__PP_ORDER_NODE`.`ACTION`: accepted values `B` User Workbench, `C` User Choice, `D` Document Action, `F` Sub Workflow, `I` User Info, `M` EMail, `P` Apps Process, `R` Apps Report, `T` Apps Task, `V` Set Variable, `W` User Window, `X` User Form, `Z` Wait (Sleep) (from application code). | accepted values `B` User Workbench, `C` User Choice, `D` Document Action, `F` Sub Workflow, `I` User Info, `M` EMail, `P` Apps Process, `R` Apps Report, `T` Apps Task, `V` Set Variable, `W` User Window, `X` User Form, `Z` Wait (Sleep): not run |
| CON-490 | `ADEMPIERE__PP_ORDER_NODE`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-491 | `ADEMPIERE__PP_ORDER_NODE`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-492 | `ADEMPIERE__PP_ORDER_NODE`.`FINISHMODE`: accepted values `A` Automatic, `M` Manual (from application code). | accepted values `A` Automatic, `M` Manual: not run |
| CON-493 | `ADEMPIERE__PP_ORDER_NODE`.`JOINELEMENT`: accepted values `A` AND, `X` XOR (from application code). | accepted values `A` AND, `X` XOR: not run |
| CON-494 | `ADEMPIERE__PP_ORDER_NODE`.`SPLITELEMENT`: accepted values `A` AND, `X` XOR (from application code). | accepted values `A` AND, `X` XOR: not run |
| CON-495 | `ADEMPIERE__PP_ORDER_NODE`.`STARTMODE`: accepted values `A` Automatic, `M` Manual (from application code). | accepted values `A` Automatic, `M` Manual: not run |
| CON-496 | `ADEMPIERE__PP_ORDER_NODE`.`SUBFLOWEXECUTION`: accepted values `A` Asynchronously, `S` Synchronously (from application code). | accepted values `A` Asynchronously, `S` Synchronously: not run |

- **16 foreign key rules** of one kind, like `ADEMPIERE__PP_ORDER_NODE`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" on `AD_COLUMN_ID`, `AD_FORM_ID`, `AD_IMAGE_ID`, `AD_PROCESS_ID`, `AD_TASK_ID`, `AD_WF_BLOCK_ID`, `AD_WF_NODE_ID`, `AD_WF_RESPONSIBLE_ID`, `AD_WINDOW_ID`, `AD_WORKFLOW_ID`, `C_BPARTNER_ID`, `ENTITYTYPE`, `PP_ORDER_ID`, `PP_ORDER_WORKFLOW_ID`, `S_RESOURCE_ID`, `WORKFLOW_ID` (CON-6213 to CON-6228; tests: not run 16).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_NODE_ID; rows deleted in the source (tombstones).
- 43 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 8 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_ORDER_NODE` — [model page](../../target/silver/tables/adempiere__pp_order_node.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_order_node-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
