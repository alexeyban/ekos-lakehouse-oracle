---
title: "TR-148 ADEMPIERE__AD_SCHEDULER"
order: 547
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.687fd2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-148 ADEMPIERE__AD_SCHEDULER

|  |  |
|---|---|
| ID | TR-148 |
| Input | `bronze_idem_ADEMPIERE.AD_SCHEDULER` (from [ADEMPIERE.AD_SCHEDULER](../../source/tables/adempiere.ad_scheduler.md)) |
| Output | `silver_ADEMPIERE.AD_SCHEDULER` — [model page](../../target/silver/tables/adempiere__ad_scheduler.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_SCHEDULER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_SCHEDULER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_SCHEDULER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISIGNOREPROCESSINGTIME` = computed as `CASE "ISIGNOREPROCESSINGTIME" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_SCHEDULER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `AD_PROCESS_ID`, `FREQUENCYTYPE`, `FREQUENCY` and 15 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-086 | `ADEMPIERE__AD_SCHEDULER`.`REPORTOUTPUTTYPE`: accepted_values ['CSV', 'HTML', 'PDF', 'XLS', 'XLSX'] (from application code). | accepted_values ['CSV', 'HTML', 'PDF', 'XLS', 'XLSX']: not run |
| CON-1001 | `silver_ADEMPIERE.AD_SCHEDULER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_SCHEDULER_ID`, `AD_SCHEDULE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `KEEPLOGDAYS`, `NAME`, `SCHEDULETYPE`, `SUPERVISOR_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-1847 | `silver_ADEMPIERE.AD_SCHEDULER` has one row per `AD_SCHEDULER_ID`. | unique: not run |
| CON-3046 | `ADEMPIERE__AD_SCHEDULER`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-3047 | `ADEMPIERE__AD_SCHEDULER`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-3048 | `ADEMPIERE__AD_SCHEDULER`.`AD_SCHEDULE_ID` references ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID". | relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID": not run |
| CON-3049 | `ADEMPIERE__AD_SCHEDULER`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3050 | `ADEMPIERE__AD_SCHEDULER`.`R_MAILTEXT_ID` references ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID". | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID": not run |
| CON-3051 | `ADEMPIERE__AD_SCHEDULER`.`SUPERVISOR_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_SCHEDULER_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_SCHEDULER` — [model page](../../target/silver/tables/adempiere__ad_scheduler.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_scheduler-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
