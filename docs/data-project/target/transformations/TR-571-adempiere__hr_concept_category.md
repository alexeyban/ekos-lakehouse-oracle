---
title: "TR-571 ADEMPIERE__HR_CONCEPT_CATEGORY"
order: 970
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.92cadc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-571 ADEMPIERE__HR_CONCEPT_CATEGORY

How `silver_ADEMPIERE.HR_CONCEPT_CATEGORY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-571 |
| Input | `bronze_idem_ADEMPIERE.HR_CONCEPT_CATEGORY` (from [ADEMPIERE.HR_CONCEPT_CATEGORY](../../source/data-model/hr/hr_concept_category.md)) |
| Output | `silver_ADEMPIERE.HR_CONCEPT_CATEGORY` — [model page](../../target/silver/tables/adempiere__hr_concept_category.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_CONCEPT_CATEGORY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_CONCEPT_CATEGORY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_CONCEPT_CATEGORY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `NAME`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HR_CONCEPT_ACCT`, `HR_CONCEPT_CATEGORY_ID`, `UPDATED`, `UPDATEDBY`, `AD_CLIENT_ID`, `VALUE`, `HR_CONCEPT_CATEGORY_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1963 | `silver_ADEMPIERE.HR_CONCEPT_CATEGORY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HR_CONCEPT_CATEGORY_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2806 | `silver_ADEMPIERE.HR_CONCEPT_CATEGORY` has one row per `HR_CONCEPT_CATEGORY_ID`. | unique: not run |
| CON-5372 | `ADEMPIERE__HR_CONCEPT_CATEGORY`.`HR_CONCEPT_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_CONCEPT_CATEGORY_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.HR_CONCEPT_CATEGORY` — [model page](../../target/silver/tables/adempiere__hr_concept_category.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_concept_category-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
