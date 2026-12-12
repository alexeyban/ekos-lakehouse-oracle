---
title: "TR-747 ADEMPIERE__PA_REPORT"
order: 1146
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.02d1fa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-747 ADEMPIERE__PA_REPORT

How `silver_ADEMPIERE.PA_REPORT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-747 |
| Input | `bronze_idem_ADEMPIERE.PA_REPORT` (from [ADEMPIERE.PA_REPORT](../../source/data-model/pa/pa_report.md)) |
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
| CON-2138 | `silver_ADEMPIERE.PA_REPORT`: `AD_CLIENT_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CALENDAR_ID`, `EXCLUDEADJUSTMENTPERIODS`, `ISACTIVE`, `LISTSOURCES`, `LISTTRX`, `NAME`, `PA_REPORTCOLUMNSET_ID`, `PA_REPORTLINESET_ID`, `PA_REPORT_ID`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2981 | `silver_ADEMPIERE.PA_REPORT` has one row per `PA_REPORT_ID`. | unique: not run |
| CON-458 | `ADEMPIERE__PA_REPORT`.`EXCLUDEADJUSTMENTPERIODS`: accepted values `0` No, `1` Only Report Period, `2` All Adjustment Periods (from application code). | accepted values `0` No, `1` Only Report Period, `2` All Adjustment Periods: not run |

- **8 foreign key rules** of one kind, like `ADEMPIERE__PA_REPORT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORG_ID`, `AD_PRINTFORMAT_ID`, `C_ACCTSCHEMA_ID`, `C_CALENDAR_ID`, `JASPERPROCESS_ID`, `PA_REPORTCOLUMNSET_ID`, `PA_REPORTCUBE_ID`, `PA_REPORTLINESET_ID` (CON-6086 to CON-6093; tests: not run 8).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_REPORT_ID; rows deleted in the source (tombstones).
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_REPORT` — [model page](../../target/silver/tables/adempiere__pa_report.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_report-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
