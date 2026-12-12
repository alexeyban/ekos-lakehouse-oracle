---
title: "TR-576 ADEMPIERE__HR_LIST"
order: 975
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d1485b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-576 ADEMPIERE__HR_LIST

How `silver_ADEMPIERE.HR_LIST` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-576 |
| Input | `bronze_idem_ADEMPIERE.HR_LIST` (from [ADEMPIERE.HR_LIST](../../source/data-model/hr/hr_list.md)) |
| Output | `silver_ADEMPIERE.HR_LIST` — [model page](../../target/silver/tables/adempiere__hr_list.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_LIST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_LIST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_LIST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISEMPLOYEE` = computed as `CASE "ISEMPLOYEE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `NAME`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HR_DEPARTMENT_ID`, `HR_EMPLOYEE_ID`, `HR_LISTTYPE_ID`, `HR_LIST_ID`, `HR_PAYROLL_ID`, `UPDATED`, `UPDATEDBY` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1968 | `silver_ADEMPIERE.HR_LIST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HR_LIST_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2811 | `silver_ADEMPIERE.HR_LIST` has one row per `HR_LIST_ID`. | unique: not run |
| CON-5385 | `ADEMPIERE__HR_LIST`.`HR_DEPARTMENT_ID` references ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID". | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID": not run |
| CON-5386 | `ADEMPIERE__HR_LIST`.`HR_EMPLOYEE_ID` references ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID". | relationships → ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID": not run |
| CON-5387 | `ADEMPIERE__HR_LIST`.`HR_LISTTYPE_ID` references ADEMPIERE__HR_LISTTYPE."HR_LISTTYPE_ID". | relationships → ADEMPIERE__HR_LISTTYPE."HR_LISTTYPE_ID": not run |
| CON-5388 | `ADEMPIERE__HR_LIST`.`HR_PAYROLL_ID` references ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID". | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_LIST_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.HR_LIST` — [model page](../../target/silver/tables/adempiere__hr_list.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_list-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
