---
title: "TR-218 ADEMPIERE__AD_WF_ACTIVITY"
order: 617
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.22b695
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-218 ADEMPIERE__AD_WF_ACTIVITY

|  |  |
|---|---|
| ID | TR-218 |
| Input | `bronze_idem_ADEMPIERE.AD_WF_ACTIVITY` (from [ADEMPIERE.AD_WF_ACTIVITY](../../source/tables/adempiere.ad_wf_activity.md)) |
| Output | `silver_ADEMPIERE.AD_WF_ACTIVITY` — [model page](../../target/silver/tables/adempiere__ad_wf_activity.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WF_ACTIVITY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_WF_ACTIVITY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_WF_ACTIVITY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_WF_ACTIVITY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_WF_PROCESS_ID`, `AD_WF_NODE_ID`, `AD_WF_RESPONSIBLE_ID`, `AD_USER_ID`, `WFSTATE` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-132 | `ADEMPIERE__AD_WF_ACTIVITY`.`WFSTATE`: accepted_values ['CA', 'CC', 'CT', 'ON', 'OR', 'OS'] (from application code). | accepted_values ['CA', 'CC', 'CT', 'ON', 'OR', 'OS']: not run |
| CON-1071 | `silver_ADEMPIERE.AD_WF_ACTIVITY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_WF_ACTIVITY_ID`, `AD_WF_NODE_ID`, `AD_WF_PROCESS_ID`, `AD_WORKFLOW_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PROCESSED`, `RECORD_ID`, `UPDATED`, `UPDATEDBY`, `WFSTATE` never NULL. | not_null (15 columns): not run 15 |
| CON-1916 | `silver_ADEMPIERE.AD_WF_ACTIVITY` has one row per `AD_WF_ACTIVITY_ID`. | unique: not run |
| CON-3286 | `ADEMPIERE__AD_WF_ACTIVITY`.`AD_MESSAGE_ID` references ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID". | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID": not run |
| CON-3287 | `ADEMPIERE__AD_WF_ACTIVITY`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3288 | `ADEMPIERE__AD_WF_ACTIVITY`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3289 | `ADEMPIERE__AD_WF_ACTIVITY`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-3290 | `ADEMPIERE__AD_WF_ACTIVITY`.`AD_WF_PROCESS_ID` references ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID". | relationships → ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID": not run |
| CON-3291 | `ADEMPIERE__AD_WF_ACTIVITY`.`AD_WF_RESPONSIBLE_ID` references ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID". | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID": not run |
| CON-3292 | `ADEMPIERE__AD_WF_ACTIVITY`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_WF_ACTIVITY_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_WF_ACTIVITY` — [model page](../../target/silver/tables/adempiere__ad_wf_activity.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_wf_activity-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
