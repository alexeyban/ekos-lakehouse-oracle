---
title: "TR-584 ADEMPIERE__HR_PROCESS"
order: 983
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.444454
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-584 ADEMPIERE__HR_PROCESS

|  |  |
|---|---|
| ID | TR-584 |
| Input | `bronze_idem_ADEMPIERE.HR_PROCESS` (from [ADEMPIERE.HR_PROCESS](../../source/tables/adempiere.hr_process.md)) |
| Output | `silver_ADEMPIERE.HR_PROCESS` — [model page](../../target/silver/tables/adempiere__hr_process.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_PROCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_PROCESS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_PROCESS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `HR_JOB_ID`, `C_DOCTYPE_ID`, `C_PAYSELECTION_ID`, `HR_PROCESS_ID`, `HR_EMPLOYEE_ID`, `NAME`, `C_DOCTYPETARGET_ID`, `COLUMNSQL`, `CREATED`, `CREATEDBY`, `DATEACCT`, `DOCACTION` and 16 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-371 | `ADEMPIERE__HR_PROCESS`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-372 | `ADEMPIERE__HR_PROCESS`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| CON-1435 | `silver_ADEMPIERE.HR_PROCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPETARGET_ID`, `DATEACCT`, `DOCACTION`, `DOCSTATUS`, `HR_PAYROLL_ID`, `HR_PROCESS_ID`, `ISACTIVE`, `NAME`, `POSTED`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2278 | `silver_ADEMPIERE.HR_PROCESS` has one row per `HR_PROCESS_ID`. | unique: not run |
| CON-4879 | `ADEMPIERE__HR_PROCESS`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-4880 | `ADEMPIERE__HR_PROCESS`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |
| CON-4881 | `ADEMPIERE__HR_PROCESS`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4882 | `ADEMPIERE__HR_PROCESS`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-4883 | `ADEMPIERE__HR_PROCESS`.`C_DOCTYPETARGET_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4884 | `ADEMPIERE__HR_PROCESS`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4885 | `ADEMPIERE__HR_PROCESS`.`C_PAYSELECTION_ID` references ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID". | relationships → ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID": not run |
| CON-4886 | `ADEMPIERE__HR_PROCESS`.`HR_DEPARTMENT_ID` references ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID". | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID": not run |
| CON-4887 | `ADEMPIERE__HR_PROCESS`.`HR_EMPLOYEE_ID` references ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID". | relationships → ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID": not run |
| CON-4888 | `ADEMPIERE__HR_PROCESS`.`HR_JOB_ID` references ADEMPIERE__HR_JOB."HR_JOB_ID". | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID": not run |
| CON-4889 | `ADEMPIERE__HR_PROCESS`.`HR_PAYROLL_ID` references ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID". | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID": not run |
| CON-4890 | `ADEMPIERE__HR_PROCESS`.`HR_PERIOD_ID` references ADEMPIERE__HR_PERIOD."HR_PERIOD_ID". | relationships → ADEMPIERE__HR_PERIOD."HR_PERIOD_ID": not run |
| CON-4891 | `ADEMPIERE__HR_PROCESS`.`REVERSAL_ID` references ADEMPIERE__HR_PROCESS."HR_PROCESS_ID". | relationships → ADEMPIERE__HR_PROCESS."HR_PROCESS_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_PROCESS_ID; rows deleted in the source (tombstones).
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.HR_PROCESS` — [model page](../../target/silver/tables/adempiere__hr_process.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__hr_process-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
