---
title: "TR-584 ADEMPIERE__HR_PROCESS"
order: 983
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f2bf30
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-584 ADEMPIERE__HR_PROCESS

How `silver_ADEMPIERE.HR_PROCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-584 |
| Input | `bronze_idem_ADEMPIERE.HR_PROCESS` (from [ADEMPIERE.HR_PROCESS](../../source/data-model/hr/hr_process.md)) |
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
| CON-1976 | `silver_ADEMPIERE.HR_PROCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPETARGET_ID`, `DATEACCT`, `DOCACTION`, `DOCSTATUS`, `HR_PAYROLL_ID`, `HR_PROCESS_ID`, `ISACTIVE`, `NAME`, `POSTED`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2819 | `silver_ADEMPIERE.HR_PROCESS` has one row per `HR_PROCESS_ID`. | unique: not run |
| CON-371 | `ADEMPIERE__HR_PROCESS`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-372 | `ADEMPIERE__HR_PROCESS`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |

- **13 foreign key rules** of one kind, like `ADEMPIERE__HR_PROCESS`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" on `AD_PRINTFORMAT_ID`, `AD_WORKFLOW_ID`, `C_BPARTNER_ID`, `C_CHARGE_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_PAYSELECTION_ID`, `HR_DEPARTMENT_ID`, `HR_EMPLOYEE_ID`, `HR_JOB_ID`, `HR_PAYROLL_ID`, `HR_PERIOD_ID`, `REVERSAL_ID` (CON-5420 to CON-5432; tests: not run 13).

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_PROCESS_ID; rows deleted in the source (tombstones).
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.HR_PROCESS` — [model page](../../target/silver/tables/adempiere__hr_process.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_process-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
