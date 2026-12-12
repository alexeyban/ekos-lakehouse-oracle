---
title: "TR-228 ADEMPIERE__AD_WF_PROCESS"
order: 627
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4b7aa9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-228 ADEMPIERE__AD_WF_PROCESS

How `silver_ADEMPIERE.AD_WF_PROCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-228 |
| Input | `bronze_idem_ADEMPIERE.AD_WF_PROCESS` (from [ADEMPIERE.AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md)) |
| Output | `silver_ADEMPIERE.AD_WF_PROCESS` — [model page](../../target/silver/tables/adempiere__ad_wf_process.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WF_PROCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_WF_PROCESS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_WF_PROCESS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_WF_PROCESS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_WORKFLOW_ID`, `AD_WF_RESPONSIBLE_ID`, `AD_USER_ID`, `WFSTATE`, `AD_MESSAGE_ID` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-146 | `ADEMPIERE__AD_WF_PROCESS`.`WFSTATE`: accepted values `CA` Aborted, `CC` Completed, `CT` Terminated, `ON` Not Started, `OR` Running, `OS` Suspended (from application code). | accepted values `CA` Aborted, `CC` Completed, `CT` Terminated, `ON` Not Started, `OR` Running, `OS` Suspended: not run |
| CON-1622 | `silver_ADEMPIERE.AD_WF_PROCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_WF_PROCESS_ID`, `AD_WF_RESPONSIBLE_ID`, `AD_WORKFLOW_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PROCESSED`, `RECORD_ID`, `UPDATED`, `UPDATEDBY`, `WFSTATE` never NULL. | not_null (14 columns): not run 14 |
| CON-2467 | `silver_ADEMPIERE.AD_WF_PROCESS` has one row per `AD_WF_PROCESS_ID`. | unique: not run |

- **8 foreign key rules** of one kind, like `ADEMPIERE__AD_WF_PROCESS`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_MESSAGE_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_USER_ID`, `AD_WF_PROCESS_ID`, `AD_WF_RESPONSIBLE_ID`, `AD_WORKFLOW_ID` (CON-3874 to CON-3881; tests: not run 8).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_WF_PROCESS_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_WF_PROCESS` — [model page](../../target/silver/tables/adempiere__ad_wf_process.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_wf_process-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
