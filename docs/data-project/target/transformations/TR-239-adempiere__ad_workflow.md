---
title: "TR-239 ADEMPIERE__AD_WORKFLOW"
order: 638
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.850526
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-239 ADEMPIERE__AD_WORKFLOW

|  |  |
|---|---|
| ID | TR-239 |
| Input | `bronze_idem_ADEMPIERE.AD_WORKFLOW` (from [ADEMPIERE.AD_WORKFLOW](../../source/tables/adempiere.ad_workflow.md)) |
| Output | `silver_ADEMPIERE.AD_WORKFLOW` — [model page](../../target/silver/tables/adempiere__ad_workflow.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WORKFLOW`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISBETAFUNCTIONALITY` = computed as `CASE "ISBETAFUNCTIONALITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `AD_WORKFLOW_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `ACCESSLEVEL`, `AD_WF_NODE_ID`, `ENTITYTYPE` and 32 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-150 | `ADEMPIERE__AD_WORKFLOW`.`ACCESSLEVEL`: accepted_values ['1', '2', '3', '4', '6', '7'] (from application code). | accepted_values ['1', '2', '3', '4', '6', '7']: not run |
| BR-151 | `ADEMPIERE__AD_WORKFLOW`.`DURATIONUNIT`: accepted_values ['D', 'M', 'Y', 'h', 'm', 's'] (from application code). | accepted_values ['D', 'M', 'Y', 'h', 'm', 's']: not run |
| BR-152 | `ADEMPIERE__AD_WORKFLOW`.`PROCESSTYPE`: accepted_values ['BF', 'CF', 'DR', 'JS', 'MR', 'PL'] (from application code). | accepted_values ['BF', 'CF', 'DR', 'JS', 'MR', 'PL']: not run |
| BR-153 | `ADEMPIERE__AD_WORKFLOW`.`PUBLISHSTATUS`: accepted_values ['R', 'T', 'U', 'V'] (from application code). | accepted_values ['R', 'T', 'U', 'V']: not run |
| BR-154 | `ADEMPIERE__AD_WORKFLOW`.`WORKFLOWTYPE`: accepted_values ['G', 'M', 'P', 'Q', 'V', 'W'] (from application code). | accepted_values ['G', 'M', 'P', 'Q', 'V', 'W']: not run |
| CON-1092 | `silver_ADEMPIERE.AD_WORKFLOW`: `ACCESSLEVEL`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `AUTHOR`, `COST`, `CREATED`, `CREATEDBY`, `DURATION`, `ENTITYTYPE`, `ISACTIVE`, `ISBETAFUNCTIONALITY`, `ISDEFAULT`, `ISVALID`, `NAME`, `PUBLISHSTATUS`, `UPDATED`, `UPDATEDBY`, `VALUE`, `VERSION`, `WAITINGTIME`, `WORKFLOWTYPE`, `WORKINGTIME` never NULL. | not_null (23 columns): not run 23 |
| CON-1937 | `silver_ADEMPIERE.AD_WORKFLOW` has one row per `AD_WORKFLOW_ID`. | unique: not run |
| CON-3372 | `ADEMPIERE__AD_WORKFLOW`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3373 | `ADEMPIERE__AD_WORKFLOW`.`AD_CTXHELP_ID` references ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID". | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID": not run |
| CON-3374 | `ADEMPIERE__AD_WORKFLOW`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3375 | `ADEMPIERE__AD_WORKFLOW`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3376 | `ADEMPIERE__AD_WORKFLOW`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-3377 | `ADEMPIERE__AD_WORKFLOW`.`AD_WF_RESPONSIBLE_ID` references ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID". | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID": not run |
| CON-3378 | `ADEMPIERE__AD_WORKFLOW`.`AD_WORKFLOWPROCESSOR_ID` references ADEMPIERE__AD_WORKFLOWPROCESSOR."AD_WORKFLOWPROCESSOR_ID". | relationships → ADEMPIERE__AD_WORKFLOWPROCESSOR."AD_WORKFLOWPROCESSOR_ID": not run |
| CON-3379 | `ADEMPIERE__AD_WORKFLOW`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-3380 | `ADEMPIERE__AD_WORKFLOW`.`S_RESOURCE_ID` references ADEMPIERE__S_RESOURCE."S_RESOURCE_ID". | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 33 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_WORKFLOW` — [model page](../../target/silver/tables/adempiere__ad_workflow.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_workflow-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
