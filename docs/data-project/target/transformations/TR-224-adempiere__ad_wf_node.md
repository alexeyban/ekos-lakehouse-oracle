---
title: "TR-224 ADEMPIERE__AD_WF_NODE"
order: 623
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.8a7ccd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-224 ADEMPIERE__AD_WF_NODE

|  |  |
|---|---|
| ID | TR-224 |
| Input | `bronze_idem_ADEMPIERE.AD_WF_NODE` (from [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md)) |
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
| BR-137 | `ADEMPIERE__AD_WF_NODE`.`ACTION`: accepted_values ['B', 'C', 'D', 'F', 'I', 'M', 'P', 'R', 'T', 'V', 'W', 'X', 'Z'] (from application code). | accepted_values ['B', 'C', 'D', 'F', 'I', 'M', 'P', 'R', 'T', 'V', 'W', 'X', 'Z']: not run |
| BR-138 | `ADEMPIERE__AD_WF_NODE`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-139 | `ADEMPIERE__AD_WF_NODE`.`DYNPRIORITYUNIT`: accepted_values ['D', 'H', 'M'] (from application code). | accepted_values ['D', 'H', 'M']: not run |
| BR-140 | `ADEMPIERE__AD_WF_NODE`.`EMAILRECIPIENT`: accepted_values ['B', 'D', 'R'] (from application code). | accepted_values ['B', 'D', 'R']: not run |
| BR-141 | `ADEMPIERE__AD_WF_NODE`.`FINISHMODE`: accepted_values ['A', 'M'] (from application code). | accepted_values ['A', 'M']: not run |
| BR-142 | `ADEMPIERE__AD_WF_NODE`.`JOINELEMENT`: accepted_values ['A', 'X'] (from application code). | accepted_values ['A', 'X']: not run |
| BR-143 | `ADEMPIERE__AD_WF_NODE`.`SPLITELEMENT`: accepted_values ['A', 'X'] (from application code). | accepted_values ['A', 'X']: not run |
| BR-144 | `ADEMPIERE__AD_WF_NODE`.`STARTMODE`: accepted_values ['A', 'M'] (from application code). | accepted_values ['A', 'M']: not run |
| BR-145 | `ADEMPIERE__AD_WF_NODE`.`SUBFLOWEXECUTION`: accepted_values ['A', 'S'] (from application code). | accepted_values ['A', 'S']: not run |
| CON-1077 | `silver_ADEMPIERE.AD_WF_NODE`: `ACTION`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_NODE_ID`, `AD_WORKFLOW_ID`, `COST`, `CREATED`, `CREATEDBY`, `DURATION`, `ENTITYTYPE`, `ISACTIVE`, `ISATTACHEDDOCUMENTTOEMAIL`, `ISCENTRALLYMAINTAINED`, `JOINELEMENT`, `LIMIT`, `NAME`, `SPLITELEMENT`, `UPDATED`, `UPDATEDBY`, `VALUE`, `WAITINGTIME`, `XPOSITION`, `YPOSITION` never NULL. | not_null (23 columns): not run 23 |
| CON-1922 | `silver_ADEMPIERE.AD_WF_NODE` has one row per `AD_WF_NODE_ID`. | unique: not run |
| CON-3305 | `ADEMPIERE__AD_WF_NODE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3306 | `ADEMPIERE__AD_WF_NODE`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3307 | `ADEMPIERE__AD_WF_NODE`.`AD_CTXHELP_ID` references ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID". | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID": not run |
| CON-3308 | `ADEMPIERE__AD_WF_NODE`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID". | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID": not run |
| CON-3309 | `ADEMPIERE__AD_WF_NODE`.`AD_IMAGE_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-3310 | `ADEMPIERE__AD_WF_NODE`.`AD_INFOWINDOW_ID` references ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID". | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID": not run |
| CON-3311 | `ADEMPIERE__AD_WF_NODE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3312 | `ADEMPIERE__AD_WF_NODE`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-3313 | `ADEMPIERE__AD_WF_NODE`.`AD_TASK_ID` references ADEMPIERE__AD_TASK."AD_TASK_ID". | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID": not run |
| CON-3314 | `ADEMPIERE__AD_WF_NODE`.`AD_WF_BLOCK_ID` references ADEMPIERE__AD_WF_BLOCK."AD_WF_BLOCK_ID". | relationships → ADEMPIERE__AD_WF_BLOCK."AD_WF_BLOCK_ID": not run |
| CON-3315 | `ADEMPIERE__AD_WF_NODE`.`AD_WF_RESPONSIBLE_ID` references ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID". | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID": not run |
| CON-3316 | `ADEMPIERE__AD_WF_NODE`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-3317 | `ADEMPIERE__AD_WF_NODE`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |
| CON-3318 | `ADEMPIERE__AD_WF_NODE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3319 | `ADEMPIERE__AD_WF_NODE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-3320 | `ADEMPIERE__AD_WF_NODE`.`R_MAILTEXT_ID` references ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID". | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID": not run |
| CON-3321 | `ADEMPIERE__AD_WF_NODE`.`S_RESOURCE_ID` references ADEMPIERE__S_RESOURCE."S_RESOURCE_ID". | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID": not run |
| CON-3322 | `ADEMPIERE__AD_WF_NODE`.`WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |

## Error handling

- No row is dropped by a filter.
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 9 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_WF_NODE` — [model page](../../target/silver/tables/adempiere__ad_wf_node.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_wf_node-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
