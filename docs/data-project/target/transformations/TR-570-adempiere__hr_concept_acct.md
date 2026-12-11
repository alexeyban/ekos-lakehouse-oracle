---
title: "TR-570 ADEMPIERE__HR_CONCEPT_ACCT"
order: 969
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.0d0363
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-570 ADEMPIERE__HR_CONCEPT_ACCT

|  |  |
|---|---|
| ID | TR-570 |
| Input | `bronze_idem_ADEMPIERE.HR_CONCEPT_ACCT` (from [ADEMPIERE.HR_CONCEPT_ACCT](../../source/tables/adempiere.hr_concept_acct.md)) |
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
| CON-1421 | `silver_ADEMPIERE.HR_CONCEPT_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `HR_CONCEPT_ACCT_ID`, `HR_CONCEPT_ID`, `HR_EXPENSE_ACCT`, `HR_REVENUE_ACCT`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2264 | `silver_ADEMPIERE.HR_CONCEPT_ACCT` has one row per `HR_CONCEPT_ACCT_ID`. | unique: not run |
| CON-4824 | `ADEMPIERE__HR_CONCEPT_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4825 | `ADEMPIERE__HR_CONCEPT_ACCT`.`C_BP_GROUP_ID` references ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID". | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID": not run |
| CON-4826 | `ADEMPIERE__HR_CONCEPT_ACCT`.`HR_CONCEPT_ID` references ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID". | relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID": not run |
| CON-4827 | `ADEMPIERE__HR_CONCEPT_ACCT`.`HR_EXPENSE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4828 | `ADEMPIERE__HR_CONCEPT_ACCT`.`HR_REVENUE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4829 | `ADEMPIERE__HR_CONCEPT_ACCT`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4830 | `ADEMPIERE__HR_CONCEPT_ACCT`.`USER2_ID` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_CONCEPT_ACCT_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.HR_CONCEPT_ACCT` — [model page](../../target/silver/tables/adempiere__hr_concept_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__hr_concept_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
