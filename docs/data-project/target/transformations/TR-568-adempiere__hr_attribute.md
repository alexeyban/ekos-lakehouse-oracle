---
title: "TR-568 ADEMPIERE__HR_ATTRIBUTE"
order: 967
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b53452
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-568 ADEMPIERE__HR_ATTRIBUTE

|  |  |
|---|---|
| ID | TR-568 |
| Input | `bronze_idem_ADEMPIERE.HR_ATTRIBUTE` (from [ADEMPIERE.HR_ATTRIBUTE](../../source/tables/adempiere.hr_attribute.md)) |
| Output | `silver_ADEMPIERE.HR_ATTRIBUTE` — [model page](../../target/silver/tables/adempiere__hr_attribute.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_ATTRIBUTE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_ATTRIBUTE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_ATTRIBUTE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_RULE_ID`, `AMOUNT`, `C_BPARTNER_ID`, `COLUMNTYPE`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HR_ATTRIBUTE_ACCT`, `HR_ATTRIBUTE_ID`, `HR_CONCEPT_ID` and 14 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-364 | `ADEMPIERE__HR_ATTRIBUTE`.`COLUMNTYPE`: accepted_values ['A', 'D', 'Q', 'T'] (from application code). | accepted_values ['A', 'D', 'Q', 'T']: not run |
| CON-1419 | `silver_ADEMPIERE.HR_ATTRIBUTE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HR_ATTRIBUTE_ID`, `HR_CONCEPT_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY`, `VALIDFROM` never NULL. | not_null (10 columns): not run 10 |
| CON-2262 | `silver_ADEMPIERE.HR_ATTRIBUTE` has one row per `HR_ATTRIBUTE_ID`. | unique: not run |
| CON-4811 | `ADEMPIERE__HR_ATTRIBUTE`.`AD_RULE_ID` references ADEMPIERE__AD_RULE."AD_RULE_ID". | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID": not run |
| CON-4812 | `ADEMPIERE__HR_ATTRIBUTE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4813 | `ADEMPIERE__HR_ATTRIBUTE`.`HR_ATTRIBUTE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4814 | `ADEMPIERE__HR_ATTRIBUTE`.`HR_CONCEPT_ID` references ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID". | relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID": not run |
| CON-4815 | `ADEMPIERE__HR_ATTRIBUTE`.`HR_DEPARTMENT_ID` references ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID". | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID": not run |
| CON-4816 | `ADEMPIERE__HR_ATTRIBUTE`.`HR_EMPLOYEE_ID` references ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID". | relationships → ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID": not run |
| CON-4817 | `ADEMPIERE__HR_ATTRIBUTE`.`HR_JOB_ID` references ADEMPIERE__HR_JOB."HR_JOB_ID". | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID": not run |
| CON-4818 | `ADEMPIERE__HR_ATTRIBUTE`.`HR_PAYROLL_ID` references ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID". | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_ATTRIBUTE_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.HR_ATTRIBUTE` — [model page](../../target/silver/tables/adempiere__hr_attribute.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__hr_attribute-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
