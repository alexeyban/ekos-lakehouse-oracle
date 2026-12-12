---
title: "TR-222 ADEMPIERE__AD_WF_EVENTAUDIT"
order: 621
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.59059d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-222 ADEMPIERE__AD_WF_EVENTAUDIT

How `silver_ADEMPIERE.AD_WF_EVENTAUDIT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-222 |
| Input | `bronze_idem_ADEMPIERE.AD_WF_EVENTAUDIT` (from [ADEMPIERE.AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md)) |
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
| CON-133 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`EVENTTYPE`: accepted values `PC` Process Created, `PX` Process Completed, `SC` State Changed (from application code). | accepted values `PC` Process Created, `PX` Process Completed, `SC` State Changed: not run |
| CON-134 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`WFSTATE`: accepted values `CA` Aborted, `CC` Completed, `CT` Terminated, `ON` Not Started, `OR` Running, `OS` Suspended (from application code). | accepted values `CA` Aborted, `CC` Completed, `CT` Terminated, `ON` Not Started, `OR` Running, `OS` Suspended: not run |
| CON-1616 | `silver_ADEMPIERE.AD_WF_EVENTAUDIT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_WF_EVENTAUDIT_ID`, `AD_WF_NODE_ID`, `AD_WF_PROCESS_ID`, `AD_WF_RESPONSIBLE_ID`, `CREATED`, `CREATEDBY`, `ELAPSEDTIMEMS`, `EVENTTYPE`, `ISACTIVE`, `RECORD_ID`, `UPDATED`, `UPDATEDBY`, `WFSTATE` never NULL. | not_null (16 columns): not run 16 |
| CON-2461 | `silver_ADEMPIERE.AD_WF_EVENTAUDIT` has one row per `AD_WF_EVENTAUDIT_ID`. | unique: not run |
| CON-3838 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3839 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3840 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-3841 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`AD_WF_PROCESS_ID` references ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID". | relationships → ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID": not run |
| CON-3842 | `ADEMPIERE__AD_WF_EVENTAUDIT`.`AD_WF_RESPONSIBLE_ID` references ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID". | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_WF_EVENTAUDIT_ID; rows deleted in the source (tombstones).
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_WF_EVENTAUDIT` — [model page](../../target/silver/tables/adempiere__ad_wf_eventaudit.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_wf_eventaudit-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
