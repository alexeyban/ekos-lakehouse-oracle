---
title: "TR-580 ADEMPIERE__HR_MOVEMENT"
order: 979
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.95f26c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-580 ADEMPIERE__HR_MOVEMENT

How `silver_ADEMPIERE.HR_MOVEMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-580 |
| Input | `bronze_idem_ADEMPIERE.HR_MOVEMENT` (from [ADEMPIERE.HR_MOVEMENT](../../source/data-model/hr/hr_movement.md)) |
| Output | `silver_ADEMPIERE.HR_MOVEMENT` — [model page](../../target/silver/tables/adempiere__hr_movement.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_MOVEMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_MOVEMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_MOVEMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISREGISTERED` = computed as `CASE "ISREGISTERED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `HR_CONCEPT_CATEGORY_ID`, `HR_PROCESS_ID`, `C_BPARTNER_ID`, `HR_CONCEPT_ID`, `COLUMNTYPE`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HR_DEPARTMENT_ID`, `HR_JOB_ID`, `HR_MOVEMENT_ID`, `QTY` and 23 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1972 | `silver_ADEMPIERE.HR_MOVEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HR_CONCEPT_ID`, `HR_MOVEMENT_ID`, `ISACTIVE`, `PROCESSED`, `UPDATED`, `UPDATEDBY`, `VALIDFROM` never NULL. | not_null (11 columns): not run 11 |
| CON-2815 | `silver_ADEMPIERE.HR_MOVEMENT` has one row per `HR_MOVEMENT_ID`. | unique: not run |
| CON-368 | `ADEMPIERE__HR_MOVEMENT`.`ACCOUNTSIGN`: accepted values `C` Credit, `D` Debit, `N` Natural (from application code). | accepted values `C` Credit, `D` Debit, `N` Natural: not run |
| CON-369 | `ADEMPIERE__HR_MOVEMENT`.`COLUMNTYPE`: accepted values `A` Amount, `D` Date, `Q` Quantity, `T` Text (from application code). | accepted values `A` Amount, `D` Date, `Q` Quantity, `T` Text: not run |

- **18 foreign key rules** of one kind, like `ADEMPIERE__HR_MOVEMENT`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_RULE_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_BP_BANKACCOUNT_ID`, `C_BP_GROUP_ID`, `C_CAMPAIGN_ID`, `C_PROJECTPHASE_ID`, `C_PROJECTTASK_ID`, `C_PROJECT_ID`, `HR_CONCEPT_CATEGORY_ID`, `HR_CONCEPT_ID`, `HR_DEPARTMENT_ID`, `HR_JOB_ID`, `HR_PROCESS_ID`, `PP_COST_COLLECTOR_ID`, `USER1_ID`, `USER2_ID` (CON-5392 to CON-5409; tests: not run 18).

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_MOVEMENT_ID; rows deleted in the source (tombstones).
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.HR_MOVEMENT` — [model page](../../target/silver/tables/adempiere__hr_movement.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_movement-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
