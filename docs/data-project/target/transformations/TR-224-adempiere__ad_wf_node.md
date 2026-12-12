---
title: "TR-224 ADEMPIERE__AD_WF_NODE"
order: 623
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4ca389
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-224 ADEMPIERE__AD_WF_NODE

How `silver_ADEMPIERE.AD_WF_NODE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-224 |
| Input | `bronze_idem_ADEMPIERE.AD_WF_NODE` (from [ADEMPIERE.AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md)) |
| Output | `silver_ADEMPIERE.AD_WF_NODE` — [model page](../../target/silver/tables/adempiere__ad_wf_node.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WF_NODE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISCENTRALLYMAINTAINED` = computed as `CASE "ISCENTRALLYMAINTAINED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISMILESTONE` = computed as `CASE "ISMILESTONE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISSUBCONTRACTING` = computed as `CASE "ISSUBCONTRACTING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISATTACHEDDOCUMENTTOEMAIL` = computed as `CASE "ISATTACHEDDOCUMENTTOEMAIL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
10. (result) Pass through `AD_WF_NODE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `AD_WORKFLOW_ID`, `ACTION`, `AD_WINDOW_ID` and 46 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-137 | `ADEMPIERE__AD_WF_NODE`.`ACTION`: accepted values `B` User Workbench, `C` User Choice, `D` Document Action, `F` Sub Workflow, `I` User Info, `M` EMail, `P` Apps Process, `R` Apps Report, `T` Apps Task, `V` Set Variable, `W` User Window, `X` User Form, `Z` Wait (Sleep) (from application code). | accepted values `B` User Workbench, `C` User Choice, `D` Document Action, `F` Sub Workflow, `I` User Info, `M` EMail, `P` Apps Process, `R` Apps Report, `T` Apps Task, `V` Set Variable, `W` User Window, `X` User Form, `Z` Wait (Sleep): not run |
| CON-138 | `ADEMPIERE__AD_WF_NODE`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-139 | `ADEMPIERE__AD_WF_NODE`.`DYNPRIORITYUNIT`: accepted values `D` Day, `H` Hour, `M` Minute (from application code). | accepted values `D` Day, `H` Hour, `M` Minute: not run |
| CON-140 | `ADEMPIERE__AD_WF_NODE`.`EMAILRECIPIENT`: accepted values `B` Document Business Partner, `D` Document Owner, `R` WF Responsible (from application code). | accepted values `B` Document Business Partner, `D` Document Owner, `R` WF Responsible: not run |
| CON-141 | `ADEMPIERE__AD_WF_NODE`.`FINISHMODE`: accepted values `A` Automatic, `M` Manual (from application code). | accepted values `A` Automatic, `M` Manual: not run |
| CON-142 | `ADEMPIERE__AD_WF_NODE`.`JOINELEMENT`: accepted values `A` AND, `X` XOR (from application code). | accepted values `A` AND, `X` XOR: not run |
| CON-143 | `ADEMPIERE__AD_WF_NODE`.`SPLITELEMENT`: accepted values `A` AND, `X` XOR (from application code). | accepted values `A` AND, `X` XOR: not run |
| CON-144 | `ADEMPIERE__AD_WF_NODE`.`STARTMODE`: accepted values `A` Automatic, `M` Manual (from application code). | accepted values `A` Automatic, `M` Manual: not run |
| CON-145 | `ADEMPIERE__AD_WF_NODE`.`SUBFLOWEXECUTION`: accepted values `A` Asynchronously, `S` Synchronously (from application code). | accepted values `A` Asynchronously, `S` Synchronously: not run |
| CON-1618 | `silver_ADEMPIERE.AD_WF_NODE`: `ACTION`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_NODE_ID`, `AD_WORKFLOW_ID`, `COST`, `CREATED`, `CREATEDBY`, `DURATION`, `ENTITYTYPE`, `ISACTIVE`, `ISATTACHEDDOCUMENTTOEMAIL`, `ISCENTRALLYMAINTAINED`, `JOINELEMENT`, `LIMIT`, `NAME`, `SPLITELEMENT`, `UPDATED`, `UPDATEDBY`, `VALUE`, `WAITINGTIME`, `XPOSITION`, `YPOSITION` never NULL. | not_null (23 columns): not run 23 |
| CON-2463 | `silver_ADEMPIERE.AD_WF_NODE` has one row per `AD_WF_NODE_ID`. | unique: not run |

- **18 foreign key rules** of one kind, like `ADEMPIERE__AD_WF_NODE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_CTXHELP_ID`, `AD_FORM_ID`, `AD_IMAGE_ID`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_TASK_ID`, `AD_WF_BLOCK_ID`, `AD_WF_RESPONSIBLE_ID`, `AD_WINDOW_ID`, `AD_WORKFLOW_ID`, `C_BPARTNER_ID`, `ENTITYTYPE`, `R_MAILTEXT_ID`, `S_RESOURCE_ID`, `WORKFLOW_ID` (CON-3846 to CON-3863; tests: not run 18).

## Error handling

- No row is dropped by a filter.
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 9 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_WF_NODE` — [model page](../../target/silver/tables/adempiere__ad_wf_node.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_wf_node-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
