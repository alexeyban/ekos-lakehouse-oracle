---
title: "TR-573 ADEMPIERE__HR_DEPARTMENT"
order: 972
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1272a3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-573 ADEMPIERE__HR_DEPARTMENT

How `silver_ADEMPIERE.HR_DEPARTMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-573 |
| Input | `bronze_idem_ADEMPIERE.HR_DEPARTMENT` (from [ADEMPIERE.HR_DEPARTMENT](../../source/data-model/hr/hr_department.md)) |
| Output | `silver_ADEMPIERE.HR_DEPARTMENT` — [model page](../../target/silver/tables/adempiere__hr_department.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_DEPARTMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_DEPARTMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_DEPARTMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `NAME`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HR_DEPARTMENT_ID`, `UPDATED`, `UPDATEDBY`, `AD_CLIENT_ID`, `VALUE`, `C_ACTIVITY_ID`, `HR_DEPARTMENT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1965 | `silver_ADEMPIERE.HR_DEPARTMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HR_DEPARTMENT_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2808 | `silver_ADEMPIERE.HR_DEPARTMENT` has one row per `HR_DEPARTMENT_ID`. | unique: not run |
| CON-5376 | `ADEMPIERE__HR_DEPARTMENT`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_DEPARTMENT_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.HR_DEPARTMENT` — [model page](../../target/silver/tables/adempiere__hr_department.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_department-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
