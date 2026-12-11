---
title: "TR-585 ADEMPIERE__HR_YEAR"
order: 984
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.1c80bd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-585 ADEMPIERE__HR_YEAR

|  |  |
|---|---|
| ID | TR-585 |
| Input | `bronze_idem_ADEMPIERE.HR_YEAR` (from [ADEMPIERE.HR_YEAR](../../source/tables/adempiere.hr_year.md)) |
| Output | `silver_ADEMPIERE.HR_YEAR` — [model page](../../target/silver/tables/adempiere__hr_year.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_YEAR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_YEAR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_YEAR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_YEAR_ID`, `CREATED`, `CREATEDBY`, `HR_PAYROLL_ID`, `HR_YEAR_ID`, `NETDAYS`, `QTY`, `STARTDATE`, `UPDATED`, `UPDATEDBY` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1436 | `silver_ADEMPIERE.HR_YEAR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_YEAR_ID`, `HR_PAYROLL_ID`, `HR_YEAR_ID`, `ISACTIVE`, `NETDAYS`, `QTY`, `STARTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2279 | `silver_ADEMPIERE.HR_YEAR` has one row per `HR_YEAR_ID`. | unique: not run |
| CON-4892 | `ADEMPIERE__HR_YEAR`.`C_YEAR_ID` references ADEMPIERE__C_YEAR."C_YEAR_ID". | relationships → ADEMPIERE__C_YEAR."C_YEAR_ID": not run |
| CON-4893 | `ADEMPIERE__HR_YEAR`.`HR_PAYROLL_ID` references ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID". | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_YEAR_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.HR_YEAR` — [model page](../../target/silver/tables/adempiere__hr_year.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__hr_year-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
