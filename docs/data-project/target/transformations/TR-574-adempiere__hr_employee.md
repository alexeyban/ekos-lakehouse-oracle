---
title: "TR-574 ADEMPIERE__HR_EMPLOYEE"
order: 973
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4c579a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-574 ADEMPIERE__HR_EMPLOYEE

How `silver_ADEMPIERE.HR_EMPLOYEE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-574 |
| Input | `bronze_idem_ADEMPIERE.HR_EMPLOYEE` (from [ADEMPIERE.HR_EMPLOYEE](../../source/data-model/hr/hr_employee.md)) |
| Output | `silver_ADEMPIERE.HR_EMPLOYEE` — [model page](../../target/silver/tables/adempiere__hr_employee.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_EMPLOYEE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_EMPLOYEE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_EMPLOYEE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `CODE`, `NAME`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `CREATED`, `CREATEDBY`, `ENDDATE`, `HR_DEPARTMENT_ID`, `HR_EMPLOYEE_ID`, `HR_JOB_ID`, `HR_PAYROLL_ID`, `NAME2` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1966 | `silver_ADEMPIERE.HR_EMPLOYEE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `HR_DEPARTMENT_ID`, `HR_EMPLOYEE_ID`, `HR_JOB_ID`, `ISACTIVE`, `STARTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2809 | `silver_ADEMPIERE.HR_EMPLOYEE` has one row per `HR_EMPLOYEE_ID`. | unique: not run |
| CON-5377 | `ADEMPIERE__HR_EMPLOYEE`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5378 | `ADEMPIERE__HR_EMPLOYEE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5379 | `ADEMPIERE__HR_EMPLOYEE`.`HR_DEPARTMENT_ID` references ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID". | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID": not run |
| CON-5380 | `ADEMPIERE__HR_EMPLOYEE`.`HR_JOB_ID` references ADEMPIERE__HR_JOB."HR_JOB_ID". | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID": not run |
| CON-5381 | `ADEMPIERE__HR_EMPLOYEE`.`HR_PAYROLL_ID` references ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID". | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_EMPLOYEE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.HR_EMPLOYEE` — [model page](../../target/silver/tables/adempiere__hr_employee.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_employee-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
