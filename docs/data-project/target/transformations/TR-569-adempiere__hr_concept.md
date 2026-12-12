---
title: "TR-569 ADEMPIERE__HR_CONCEPT"
order: 968
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.58ee48
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-569 ADEMPIERE__HR_CONCEPT

How `silver_ADEMPIERE.HR_CONCEPT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-569 |
| Input | `bronze_idem_ADEMPIERE.HR_CONCEPT` (from [ADEMPIERE.HR_CONCEPT](../../source/data-model/hr/hr_concept.md)) |
| Output | `silver_ADEMPIERE.HR_CONCEPT` — [model page](../../target/silver/tables/adempiere__hr_concept.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_CONCEPT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_CONCEPT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_CONCEPT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 8 Y/N flags become booleans (`Y` true, `N` false): `ISREADWRITE`, `ISRECEIPT`, `ISPAID`, `ISACTIVE`, `ISEMPLOYEE`, `ISPRINTED`, `ISREGISTERED`, `ISDEFAULT`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `ACCOUNTSIGN`, `VALUE`, `NAME`, `HR_CONCEPT_CATEGORY_ID`, `HR_CONCEPT_ID`, `HR_DEPARTMENT_ID`, `HR_JOB_ID`, `HR_PAYROLL_ID`, `AD_CLIENT_ID`, `TYPE`, `UPDATED`, `UPDATEDBY` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1961 | `silver_ADEMPIERE.HR_CONCEPT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COLUMNTYPE`, `CREATED`, `CREATEDBY`, `HR_CONCEPT_ID`, `ISACTIVE`, `NAME`, `TYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2804 | `silver_ADEMPIERE.HR_CONCEPT` has one row per `HR_CONCEPT_ID`. | unique: not run |
| CON-365 | `ADEMPIERE__HR_CONCEPT`.`ACCOUNTSIGN`: accepted values `C` Credit, `D` Debit, `N` Natural (from application code). | accepted values `C` Credit, `D` Debit, `N` Natural: not run |
| CON-366 | `ADEMPIERE__HR_CONCEPT`.`COLUMNTYPE`: accepted values `A` Amount, `D` Date, `Q` Quantity, `T` Text (from application code). | accepted values `A` Amount, `D` Date, `Q` Quantity, `T` Text: not run |
| CON-367 | `ADEMPIERE__HR_CONCEPT`.`TYPE`: accepted values `C` Concept, `E` Rule Engine, `I` Information, `R` Reference (from application code). | accepted values `C` Concept, `E` Rule Engine, `I` Information, `R` Reference: not run |
| CON-5360 | `ADEMPIERE__HR_CONCEPT`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-5361 | `ADEMPIERE__HR_CONCEPT`.`HR_CONCEPT_CATEGORY_ID` references ADEMPIERE__HR_CONCEPT_CATEGORY."HR_CONCEPT_CATEGORY_ID". | relationships → ADEMPIERE__HR_CONCEPT_CATEGORY."HR_CONCEPT_CATEGORY_ID": not run |
| CON-5362 | `ADEMPIERE__HR_CONCEPT`.`HR_DEPARTMENT_ID` references ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID". | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID": not run |
| CON-5363 | `ADEMPIERE__HR_CONCEPT`.`HR_JOB_ID` references ADEMPIERE__HR_JOB."HR_JOB_ID". | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID": not run |
| CON-5364 | `ADEMPIERE__HR_CONCEPT`.`HR_PAYROLL_ID` references ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID". | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_CONCEPT_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.HR_CONCEPT` — [model page](../../target/silver/tables/adempiere__hr_concept.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_concept-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
