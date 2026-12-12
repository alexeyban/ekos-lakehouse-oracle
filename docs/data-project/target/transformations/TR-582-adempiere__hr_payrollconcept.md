---
title: "TR-582 ADEMPIERE__HR_PAYROLLCONCEPT"
order: 981
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7268a3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-582 ADEMPIERE__HR_PAYROLLCONCEPT

How `silver_ADEMPIERE.HR_PAYROLLCONCEPT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-582 |
| Input | `bronze_idem_ADEMPIERE.HR_PAYROLLCONCEPT` (from [ADEMPIERE.HR_PAYROLLCONCEPT](../../source/data-model/hr/hr_payrollconcept.md)) |
| Output | `silver_ADEMPIERE.HR_PAYROLLCONCEPT` — [model page](../../target/silver/tables/adempiere__hr_payrollconcept.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_PAYROLLCONCEPT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_PAYROLLCONCEPT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_PAYROLLCONCEPT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDISPLAYED` = computed as `CASE "ISDISPLAYED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISINCLUDE` = computed as `CASE "ISINCLUDE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `NAME`, `AD_ORG_ID`, `AD_RULE_ID`, `CREATED`, `CREATEDBY`, `HR_CONCEPT_ID`, `HR_PAYROLLCONCEPT_ID`, `HR_PAYROLL_ID`, `SEQNO`, `UPDATED`, `AD_CLIENT_ID`, `UPDATEDBY` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1974 | `silver_ADEMPIERE.HR_PAYROLLCONCEPT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HR_CONCEPT_ID`, `HR_PAYROLLCONCEPT_ID`, `HR_PAYROLL_ID`, `ISACTIVE`, `ISPRINTED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2817 | `silver_ADEMPIERE.HR_PAYROLLCONCEPT` has one row per `HR_PAYROLLCONCEPT_ID`. | unique: not run |
| CON-5413 | `ADEMPIERE__HR_PAYROLLCONCEPT`.`AD_RULE_ID` references ADEMPIERE__AD_RULE."AD_RULE_ID". | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID": not run |
| CON-5414 | `ADEMPIERE__HR_PAYROLLCONCEPT`.`HR_CONCEPT_ID` references ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID". | relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID": not run |
| CON-5415 | `ADEMPIERE__HR_PAYROLLCONCEPT`.`HR_PAYROLL_ID` references ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID". | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_PAYROLLCONCEPT_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.HR_PAYROLLCONCEPT` — [model page](../../target/silver/tables/adempiere__hr_payrollconcept.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_payrollconcept-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
