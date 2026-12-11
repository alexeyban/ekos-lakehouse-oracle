---
title: "TR-768 ADEMPIERE__PP_ORDER_NODE"
order: 1167
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.44f291
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-768 ADEMPIERE__PP_ORDER_NODE

|  |  |
|---|---|
| ID | TR-768 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER_NODE` (from [ADEMPIERE.PP_ORDER_NODE](../../source/tables/adempiere.pp_order_node.md)) |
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
| BR-489 | `ADEMPIERE__PP_ORDER_NODE`.`ACTION`: accepted_values ['B', 'C', 'D', 'F', 'I', 'M', 'P', 'R', 'T', 'V', 'W', 'X', 'Z'] (from application code). | accepted_values ['B', 'C', 'D', 'F', 'I', 'M', 'P', 'R', 'T', 'V', 'W', 'X', 'Z']: not run |
| BR-490 | `ADEMPIERE__PP_ORDER_NODE`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-491 | `ADEMPIERE__PP_ORDER_NODE`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-492 | `ADEMPIERE__PP_ORDER_NODE`.`FINISHMODE`: accepted_values ['A', 'M'] (from application code). | accepted_values ['A', 'M']: not run |
| BR-493 | `ADEMPIERE__PP_ORDER_NODE`.`JOINELEMENT`: accepted_values ['A', 'X'] (from application code). | accepted_values ['A', 'X']: not run |
| BR-494 | `ADEMPIERE__PP_ORDER_NODE`.`SPLITELEMENT`: accepted_values ['A', 'X'] (from application code). | accepted_values ['A', 'X']: not run |
| BR-495 | `ADEMPIERE__PP_ORDER_NODE`.`STARTMODE`: accepted_values ['A', 'M'] (from application code). | accepted_values ['A', 'M']: not run |
| BR-496 | `ADEMPIERE__PP_ORDER_NODE`.`SUBFLOWEXECUTION`: accepted_values ['A', 'S'] (from application code). | accepted_values ['A', 'S']: not run |
| CON-1618 | `silver_ADEMPIERE.PP_ORDER_NODE`: `ACTION`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_NODE_ID`, `AD_WORKFLOW_ID`, `COST`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISCENTRALLYMAINTAINED`, `JOINELEMENT`, `LIMIT`, `NAME`, `PP_ORDER_ID`, `PP_ORDER_NODE_ID`, `PP_ORDER_WORKFLOW_ID`, `PRIORITY`, `SPLITELEMENT`, `UPDATED`, `UPDATEDBY`, `VALUE`, `WAITINGTIME`, `WORKINGTIME`, `XPOSITION`, `YPOSITION` never NULL. | not_null (26 columns): not run 26 |
| CON-2461 | `silver_ADEMPIERE.PP_ORDER_NODE` has one row per `PP_ORDER_NODE_ID`. | unique: not run |
| CON-5672 | `ADEMPIERE__PP_ORDER_NODE`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-5673 | `ADEMPIERE__PP_ORDER_NODE`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID". | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID": not run |
| CON-5674 | `ADEMPIERE__PP_ORDER_NODE`.`AD_IMAGE_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-5675 | `ADEMPIERE__PP_ORDER_NODE`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-5676 | `ADEMPIERE__PP_ORDER_NODE`.`AD_TASK_ID` references ADEMPIERE__AD_TASK."AD_TASK_ID". | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID": not run |
| CON-5677 | `ADEMPIERE__PP_ORDER_NODE`.`AD_WF_BLOCK_ID` references ADEMPIERE__AD_WF_BLOCK."AD_WF_BLOCK_ID". | relationships → ADEMPIERE__AD_WF_BLOCK."AD_WF_BLOCK_ID": not run |
| CON-5678 | `ADEMPIERE__PP_ORDER_NODE`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-5679 | `ADEMPIERE__PP_ORDER_NODE`.`AD_WF_RESPONSIBLE_ID` references ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID". | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID": not run |
| CON-5680 | `ADEMPIERE__PP_ORDER_NODE`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-5681 | `ADEMPIERE__PP_ORDER_NODE`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |
| CON-5682 | `ADEMPIERE__PP_ORDER_NODE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5683 | `ADEMPIERE__PP_ORDER_NODE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-5684 | `ADEMPIERE__PP_ORDER_NODE`.`PP_ORDER_ID` references ADEMPIERE__PP_ORDER."PP_ORDER_ID". | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID": not run |
| CON-5685 | `ADEMPIERE__PP_ORDER_NODE`.`PP_ORDER_WORKFLOW_ID` references ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID". | relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID": not run |
| CON-5686 | `ADEMPIERE__PP_ORDER_NODE`.`S_RESOURCE_ID` references ADEMPIERE__S_RESOURCE."S_RESOURCE_ID". | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID": not run |
| CON-5687 | `ADEMPIERE__PP_ORDER_NODE`.`WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_NODE_ID; rows deleted in the source (tombstones).
- 43 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 8 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_ORDER_NODE` — [model page](../../target/silver/tables/adempiere__pp_order_node.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pp_order_node-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
