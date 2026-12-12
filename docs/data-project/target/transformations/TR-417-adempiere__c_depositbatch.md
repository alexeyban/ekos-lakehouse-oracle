---
title: "TR-417 ADEMPIERE__C_DEPOSITBATCH"
order: 816
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b1f8d0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-417 ADEMPIERE__C_DEPOSITBATCH

How `silver_ADEMPIERE.C_DEPOSITBATCH` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-417 |
| Input | `bronze_idem_ADEMPIERE.C_DEPOSITBATCH` (from [ADEMPIERE.C_DEPOSITBATCH](../../source/data-model/c/c_depositbatch.md)) |
| Output | `silver_ADEMPIERE.C_DEPOSITBATCH` — [model page](../../target/silver/tables/adempiere__c_depositbatch.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_DEPOSITBATCH`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_BANKACCOUNT_ID`, `C_DOCTYPE_ID`, `CREATED`, `CREATEDBY`, `CREATEFROM`, `DATEDEPOSIT`, `DATEDOC`, `DEPOSITAMT`, `DESCRIPTION`, `DOCSTATUS` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1810 | `silver_ADEMPIERE.C_DEPOSITBATCH`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BANKACCOUNT_ID`, `C_CURRENCY_ID`, `C_DEPOSITBATCH_ID`, `C_DOCTYPE_ID`, `DATEDEPOSIT`, `DATEDOC`, `DEPOSITAMT`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2654 | `silver_ADEMPIERE.C_DEPOSITBATCH` has one row per `C_DEPOSITBATCH_ID`. | unique: not run |
| CON-268 | `ADEMPIERE__C_DEPOSITBATCH`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-269 | `ADEMPIERE__C_DEPOSITBATCH`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-4614 | `ADEMPIERE__C_DEPOSITBATCH`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-4615 | `ADEMPIERE__C_DEPOSITBATCH`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4616 | `ADEMPIERE__C_DEPOSITBATCH`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_DEPOSITBATCH` — [model page](../../target/silver/tables/adempiere__c_depositbatch.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_depositbatch-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
