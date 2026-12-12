---
title: "TR-570 ADEMPIERE__HR_CONCEPT_ACCT"
order: 969
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.474dac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-570 ADEMPIERE__HR_CONCEPT_ACCT

How `silver_ADEMPIERE.HR_CONCEPT_ACCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-570 |
| Input | `bronze_idem_ADEMPIERE.HR_CONCEPT_ACCT` (from [ADEMPIERE.HR_CONCEPT_ACCT](../../source/data-model/hr/hr_concept_acct.md)) |
| Output | `silver_ADEMPIERE.HR_CONCEPT_ACCT` — [model page](../../target/silver/tables/adempiere__hr_concept_acct.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_CONCEPT_ACCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_CONCEPT_ACCT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_CONCEPT_ACCT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISBALANCING` = computed as `CASE "ISBALANCING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_BP_GROUP_ID`, `USER1_ID`, `USER2_ID`, `CREATEDBY`, `HR_CONCEPT_ACCT_ID`, `HR_CONCEPT_ID`, `AD_CLIENT_ID`, `HR_REVENUE_ACCT`, `UPDATED`, `UPDATEDBY`, `HR_EXPENSE_ACCT`, `AD_ORG_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1962 | `silver_ADEMPIERE.HR_CONCEPT_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `HR_CONCEPT_ACCT_ID`, `HR_CONCEPT_ID`, `HR_EXPENSE_ACCT`, `HR_REVENUE_ACCT`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2805 | `silver_ADEMPIERE.HR_CONCEPT_ACCT` has one row per `HR_CONCEPT_ACCT_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__HR_CONCEPT_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" on `C_ACCTSCHEMA_ID`, `C_BP_GROUP_ID`, `HR_CONCEPT_ID`, `HR_EXPENSE_ACCT`, `HR_REVENUE_ACCT`, `USER1_ID`, `USER2_ID` (CON-5365 to CON-5371; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_CONCEPT_ACCT_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.HR_CONCEPT_ACCT` — [model page](../../target/silver/tables/adempiere__hr_concept_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_concept_acct-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
