---
title: "TR-222 ADEMPIERE__AD_WF_EVENTAUDIT"
order: 621
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.6e2711
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-222 ADEMPIERE__AD_WF_EVENTAUDIT

|  |  |
|---|---|
| ID | TR-222 |
| Input | `bronze_idem_ADEMPIERE.AD_WF_EVENTAUDIT` (from [ADEMPIERE.AD_WF_EVENTAUDIT](../../source/tables/adempiere.ad_wf_eventaudit.md)) |
| Output | `silver_ADEMPIERE.AD_WF_EVENTAUDIT` — [model page](../../target/silver/tables/adempiere__ad_wf_eventaudit.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WF_EVENTAUDIT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_WF_EVENTAUDIT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_WF_EVENTAUDIT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_WF_EVENTAUDIT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `EVENTTYPE`, `WFSTATE`, `AD_WF_PROCESS_ID`, `AD_WF_NODE_ID`, `AD_TABLE_ID` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-133 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`EVENTTYPE`: accepted_values ['PC', 'PX', 'SC'] (from application code). | accepted_values ['PC', 'PX', 'SC']: not run |
| BR-134 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`WFSTATE`: accepted_values ['CA', 'CC', 'CT', 'ON', 'OR', 'OS'] (from application code). | accepted_values ['CA', 'CC', 'CT', 'ON', 'OR', 'OS']: not run |
| CON-1075 | `silver_ADEMPIERE.AD_WF_EVENTAUDIT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_WF_EVENTAUDIT_ID`, `AD_WF_NODE_ID`, `AD_WF_PROCESS_ID`, `AD_WF_RESPONSIBLE_ID`, `CREATED`, `CREATEDBY`, `ELAPSEDTIMEMS`, `EVENTTYPE`, `ISACTIVE`, `RECORD_ID`, `UPDATED`, `UPDATEDBY`, `WFSTATE` never NULL. | not_null (16 columns): not run 16 |
| CON-1920 | `silver_ADEMPIERE.AD_WF_EVENTAUDIT` has one row per `AD_WF_EVENTAUDIT_ID`. | unique: not run |
| CON-3297 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3298 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3299 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-3300 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`AD_WF_PROCESS_ID` references ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID". | relationships → ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID": not run |
| CON-3301 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`AD_WF_RESPONSIBLE_ID` references ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID". | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_WF_EVENTAUDIT_ID; rows deleted in the source (tombstones).
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_WF_EVENTAUDIT` — [model page](../../target/silver/tables/adempiere__ad_wf_eventaudit.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_wf_eventaudit-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
