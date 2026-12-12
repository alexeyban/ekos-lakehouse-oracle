---
title: "TR-148 ADEMPIERE__AD_SCHEDULER"
order: 547
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.38dd85
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-148 ADEMPIERE__AD_SCHEDULER

How `silver_ADEMPIERE.AD_SCHEDULER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-148 |
| Input | `bronze_idem_ADEMPIERE.AD_SCHEDULER` (from [ADEMPIERE.AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md)) |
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
| CON-086 | `ADEMPIERE__AD_SCHEDULER`.`REPORTOUTPUTTYPE`: accepted values `CSV` CSV, `HTML` HTML, `PDF` PDF, `XLS` XLS, `XLSX` XLSX (from application code). | accepted values `CSV` CSV, `HTML` HTML, `PDF` PDF, `XLS` XLS, `XLSX` XLSX: not run |
| CON-1542 | `silver_ADEMPIERE.AD_SCHEDULER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_SCHEDULER_ID`, `AD_SCHEDULE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `KEEPLOGDAYS`, `NAME`, `SCHEDULETYPE`, `SUPERVISOR_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2388 | `silver_ADEMPIERE.AD_SCHEDULER` has one row per `AD_SCHEDULER_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__AD_SCHEDULER`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" on `AD_PRINTFORMAT_ID`, `AD_PROCESS_ID`, `AD_SCHEDULE_ID`, `AD_TABLE_ID`, `R_MAILTEXT_ID`, `SUPERVISOR_ID` (CON-3587 to CON-3592; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_SCHEDULER_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_SCHEDULER` — [model page](../../target/silver/tables/adempiere__ad_scheduler.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_scheduler-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
