---
title: "TR-583 ADEMPIERE__HR_PERIOD"
order: 982
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.880fb2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-583 ADEMPIERE__HR_PERIOD

|  |  |
|---|---|
| ID | TR-583 |
| Input | `bronze_idem_ADEMPIERE.HR_PERIOD` (from [ADEMPIERE.HR_PERIOD](../../source/tables/adempiere.hr_period.md)) |
| Output | `silver_ADEMPIERE.HR_PERIOD` — [model page](../../target/silver/tables/adempiere__hr_period.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_PERIOD`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_PERIOD_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_PERIOD_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `NAME`, `AD_ORG_ID`, `C_PERIOD_ID`, `C_YEAR_ID`, `CREATED`, `CREATEDBY`, `DATEACCT`, `DESCRIPTION`, `ENDDATE`, `HR_PAYROLL_ID`, `HR_PERIOD_ID`, `HR_YEAR_ID` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1434 | `silver_ADEMPIERE.HR_PERIOD`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PERIOD_ID`, `C_YEAR_ID`, `DATEACCT`, `HR_PAYROLL_ID`, `HR_PERIOD_ID`, `ISACTIVE`, `NAME`, `PERIODNO`, `STARTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2277 | `silver_ADEMPIERE.HR_PERIOD` has one row per `HR_PERIOD_ID`. | unique: not run |
| CON-4875 | `ADEMPIERE__HR_PERIOD`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |
| CON-4876 | `ADEMPIERE__HR_PERIOD`.`C_YEAR_ID` references ADEMPIERE__C_YEAR."C_YEAR_ID". | relationships → ADEMPIERE__C_YEAR."C_YEAR_ID": not run |
| CON-4877 | `ADEMPIERE__HR_PERIOD`.`HR_PAYROLL_ID` references ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID". | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID": not run |
| CON-4878 | `ADEMPIERE__HR_PERIOD`.`HR_YEAR_ID` references ADEMPIERE__HR_YEAR."HR_YEAR_ID". | relationships → ADEMPIERE__HR_YEAR."HR_YEAR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_PERIOD_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.HR_PERIOD` — [model page](../../target/silver/tables/adempiere__hr_period.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__hr_period-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
