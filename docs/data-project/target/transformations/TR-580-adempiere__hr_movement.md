---
title: "TR-580 ADEMPIERE__HR_MOVEMENT"
order: 979
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ddf262
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-580 ADEMPIERE__HR_MOVEMENT

|  |  |
|---|---|
| ID | TR-580 |
| Input | `bronze_idem_ADEMPIERE.HR_MOVEMENT` (from [ADEMPIERE.HR_MOVEMENT](../../source/tables/adempiere.hr_movement.md)) |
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
| BR-368 | `ADEMPIERE__HR_MOVEMENT`.`ACCOUNTSIGN`: accepted_values ['C', 'D', 'N'] (from application code). | accepted_values ['C', 'D', 'N']: not run |
| BR-369 | `ADEMPIERE__HR_MOVEMENT`.`COLUMNTYPE`: accepted_values ['A', 'D', 'Q', 'T'] (from application code). | accepted_values ['A', 'D', 'Q', 'T']: not run |
| CON-1431 | `silver_ADEMPIERE.HR_MOVEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HR_CONCEPT_ID`, `HR_MOVEMENT_ID`, `ISACTIVE`, `PROCESSED`, `UPDATED`, `UPDATEDBY`, `VALIDFROM` never NULL. | not_null (11 columns): not run 11 |
| CON-2274 | `silver_ADEMPIERE.HR_MOVEMENT` has one row per `HR_MOVEMENT_ID`. | unique: not run |
| CON-4851 | `ADEMPIERE__HR_MOVEMENT`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4852 | `ADEMPIERE__HR_MOVEMENT`.`AD_RULE_ID` references ADEMPIERE__AD_RULE."AD_RULE_ID". | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID": not run |
| CON-4853 | `ADEMPIERE__HR_MOVEMENT`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4854 | `ADEMPIERE__HR_MOVEMENT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4855 | `ADEMPIERE__HR_MOVEMENT`.`C_BP_BANKACCOUNT_ID` references ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID": not run |
| CON-4856 | `ADEMPIERE__HR_MOVEMENT`.`C_BP_GROUP_ID` references ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID". | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID": not run |
| CON-4857 | `ADEMPIERE__HR_MOVEMENT`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4858 | `ADEMPIERE__HR_MOVEMENT`.`C_PROJECTPHASE_ID` references ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID". | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID": not run |
| CON-4859 | `ADEMPIERE__HR_MOVEMENT`.`C_PROJECTTASK_ID` references ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID". | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID": not run |
| CON-4860 | `ADEMPIERE__HR_MOVEMENT`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4861 | `ADEMPIERE__HR_MOVEMENT`.`HR_CONCEPT_CATEGORY_ID` references ADEMPIERE__HR_CONCEPT_CATEGORY."HR_CONCEPT_CATEGORY_ID". | relationships → ADEMPIERE__HR_CONCEPT_CATEGORY."HR_CONCEPT_CATEGORY_ID": not run |
| CON-4862 | `ADEMPIERE__HR_MOVEMENT`.`HR_CONCEPT_ID` references ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID". | relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID": not run |
| CON-4863 | `ADEMPIERE__HR_MOVEMENT`.`HR_DEPARTMENT_ID` references ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID". | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID": not run |
| CON-4864 | `ADEMPIERE__HR_MOVEMENT`.`HR_JOB_ID` references ADEMPIERE__HR_JOB."HR_JOB_ID". | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID": not run |
| CON-4865 | `ADEMPIERE__HR_MOVEMENT`.`HR_PROCESS_ID` references ADEMPIERE__HR_PROCESS."HR_PROCESS_ID". | relationships → ADEMPIERE__HR_PROCESS."HR_PROCESS_ID": not run |
| CON-4866 | `ADEMPIERE__HR_MOVEMENT`.`PP_COST_COLLECTOR_ID` references ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID". | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID": not run |
| CON-4867 | `ADEMPIERE__HR_MOVEMENT`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4868 | `ADEMPIERE__HR_MOVEMENT`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_MOVEMENT_ID; rows deleted in the source (tombstones).
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.HR_MOVEMENT` — [model page](../../target/silver/tables/adempiere__hr_movement.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__hr_movement-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
