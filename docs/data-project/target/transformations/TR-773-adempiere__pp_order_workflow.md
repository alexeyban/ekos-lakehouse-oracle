---
title: "TR-773 ADEMPIERE__PP_ORDER_WORKFLOW"
order: 1172
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b28cd2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-773 ADEMPIERE__PP_ORDER_WORKFLOW

|  |  |
|---|---|
| ID | TR-773 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER_WORKFLOW` (from [ADEMPIERE.PP_ORDER_WORKFLOW](../../source/tables/adempiere.pp_order_workflow.md)) |
| Output | `silver_ADEMPIERE.PP_ORDER_WORKFLOW` — [model page](../../target/silver/tables/adempiere__pp_order_workflow.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_ORDER_WORKFLOW`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_ORDER_WORKFLOW_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_ORDER_WORKFLOW_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `WORKFLOWTYPE`, `NAME`, `AD_TABLE_ID`, `AD_WF_NODE_ID`, `AD_WF_RESPONSIBLE_ID`, `AD_WORKFLOWPROCESSOR_ID`, `AD_WORKFLOW_ID`, `ACCESSLEVEL`, `AUTHOR`, `COST`, `CREATED`, `CREATEDBY` and 33 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-497 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`ACCESSLEVEL`: accepted_values ['1', '2', '3', '4', '6', '7'] (from application code). | accepted_values ['1', '2', '3', '4', '6', '7']: not run |
| BR-498 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`DURATIONUNIT`: accepted_values ['D', 'M', 'Y', 'h', 'm', 's'] (from application code). | accepted_values ['D', 'M', 'Y', 'h', 'm', 's']: not run |
| BR-499 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`PROCESSTYPE`: accepted_values ['BF', 'CF', 'DR', 'JS', 'MR', 'PL'] (from application code). | accepted_values ['BF', 'CF', 'DR', 'JS', 'MR', 'PL']: not run |
| BR-500 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`PUBLISHSTATUS`: accepted_values ['R', 'T', 'U', 'V'] (from application code). | accepted_values ['R', 'T', 'U', 'V']: not run |
| BR-501 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`WORKFLOWTYPE`: accepted_values ['M', 'Q', 'S', 'T'] (from application code). | accepted_values ['M', 'Q', 'S', 'T']: not run |
| CON-1623 | `silver_ADEMPIERE.PP_ORDER_WORKFLOW`: `ACCESSLEVEL`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `AUTHOR`, `CREATED`, `CREATEDBY`, `DURATION`, `DURATIONUNIT`, `ENTITYTYPE`, `ISACTIVE`, `LIMIT`, `NAME`, `PP_ORDER_ID`, `PP_ORDER_WORKFLOW_ID`, `PRIORITY`, `PUBLISHSTATUS`, `UPDATED`, `UPDATEDBY`, `VERSION`, `WAITINGTIME` never NULL. | not_null (21 columns): not run 21 |
| CON-2466 | `silver_ADEMPIERE.PP_ORDER_WORKFLOW` has one row per `PP_ORDER_WORKFLOW_ID`. | unique: not run |
| CON-5704 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-5705 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-5706 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`AD_WF_RESPONSIBLE_ID` references ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID". | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID": not run |
| CON-5707 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`AD_WORKFLOWPROCESSOR_ID` references ADEMPIERE__AD_WORKFLOWPROCESSOR."AD_WORKFLOWPROCESSOR_ID". | relationships → ADEMPIERE__AD_WORKFLOWPROCESSOR."AD_WORKFLOWPROCESSOR_ID": not run |
| CON-5708 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |
| CON-5709 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-5710 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`PP_ORDER_ID` references ADEMPIERE__PP_ORDER."PP_ORDER_ID". | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID": not run |
| CON-5711 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`PP_ORDER_NODE_ID` references ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID". | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID": not run |
| CON-5712 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`S_RESOURCE_ID` references ADEMPIERE__S_RESOURCE."S_RESOURCE_ID". | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_WORKFLOW_ID; rows deleted in the source (tombstones).
- 31 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_ORDER_WORKFLOW` — [model page](../../target/silver/tables/adempiere__pp_order_workflow.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pp_order_workflow-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
