---
title: "TR-747 ADEMPIERE__PA_REPORT"
order: 1146
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b3b418
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-747 ADEMPIERE__PA_REPORT

|  |  |
|---|---|
| ID | TR-747 |
| Input | `bronze_idem_ADEMPIERE.PA_REPORT` (from [ADEMPIERE.PA_REPORT](../../source/tables/adempiere.pa_report.md)) |
| Output | `silver_ADEMPIERE.PA_REPORT` — [model page](../../target/silver/tables/adempiere__pa_report.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_REPORT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_REPORT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_REPORT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `LISTSOURCES` = computed as `CASE "LISTSOURCES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `LISTTRX` = computed as `CASE "LISTTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `LISTSOURCESXTRX` = computed as `CASE "LISTSOURCESXTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `PA_REPORT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `PA_REPORTLINESET_ID`, `PA_REPORTCOLUMNSET_ID`, `C_ACCTSCHEMA_ID` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-458 | `ADEMPIERE__PA_REPORT`.`EXCLUDEADJUSTMENTPERIODS`: accepted_values ['0', '1', '2'] (from application code). | accepted_values ['0', '1', '2']: not run |
| CON-1597 | `silver_ADEMPIERE.PA_REPORT`: `AD_CLIENT_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CALENDAR_ID`, `EXCLUDEADJUSTMENTPERIODS`, `ISACTIVE`, `LISTSOURCES`, `LISTTRX`, `NAME`, `PA_REPORTCOLUMNSET_ID`, `PA_REPORTLINESET_ID`, `PA_REPORT_ID`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2440 | `silver_ADEMPIERE.PA_REPORT` has one row per `PA_REPORT_ID`. | unique: not run |
| CON-5545 | `ADEMPIERE__PA_REPORT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5546 | `ADEMPIERE__PA_REPORT`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-5547 | `ADEMPIERE__PA_REPORT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-5548 | `ADEMPIERE__PA_REPORT`.`C_CALENDAR_ID` references ADEMPIERE__C_CALENDAR."C_CALENDAR_ID". | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID": not run |
| CON-5549 | `ADEMPIERE__PA_REPORT`.`JASPERPROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-5550 | `ADEMPIERE__PA_REPORT`.`PA_REPORTCOLUMNSET_ID` references ADEMPIERE__PA_REPORTCOLUMNSET."PA_REPORTCOLUMNSET_ID". | relationships → ADEMPIERE__PA_REPORTCOLUMNSET."PA_REPORTCOLUMNSET_ID": not run |
| CON-5551 | `ADEMPIERE__PA_REPORT`.`PA_REPORTCUBE_ID` references ADEMPIERE__PA_REPORTCUBE."PA_REPORTCUBE_ID". | relationships → ADEMPIERE__PA_REPORTCUBE."PA_REPORTCUBE_ID": not run |
| CON-5552 | `ADEMPIERE__PA_REPORT`.`PA_REPORTLINESET_ID` references ADEMPIERE__PA_REPORTLINESET."PA_REPORTLINESET_ID". | relationships → ADEMPIERE__PA_REPORTLINESET."PA_REPORTLINESET_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_REPORT_ID; rows deleted in the source (tombstones).
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_REPORT` — [model page](../../target/silver/tables/adempiere__pa_report.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_report-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
