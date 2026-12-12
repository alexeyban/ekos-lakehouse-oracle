---
title: "TR-358 ADEMPIERE__C_ALLOCATIONHDR"
order: 757
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.27eea7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-358 ADEMPIERE__C_ALLOCATIONHDR

How `silver_ADEMPIERE.C_ALLOCATIONHDR` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-358 |
| Input | `bronze_idem_ADEMPIERE.C_ALLOCATIONHDR` (from [ADEMPIERE.C_ALLOCATIONHDR](../../source/data-model/c/c_allocationhdr.md)) |
| Output | `silver_ADEMPIERE.C_ALLOCATIONHDR` — [model page](../../target/silver/tables/adempiere__c_allocationhdr.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ALLOCATIONHDR`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 6 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISMANUAL`, `ISAPPROVED`, `PROCESSING`, `PROCESSED`, `POSTED`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_ALLOCATIONHDR_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DESCRIPTION`, `DATETRX`, `DATEACCT`, `C_CURRENCY_ID` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1751 | `silver_ADEMPIERE.C_ALLOCATIONHDR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `APPROVALAMT`, `CREATED`, `CREATEDBY`, `C_ALLOCATIONHDR_ID`, `C_CURRENCY_ID`, `DATEACCT`, `DATETRX`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `ISMANUAL`, `POSTED`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-236 | `ADEMPIERE__C_ALLOCATIONHDR`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-237 | `ADEMPIERE__C_ALLOCATIONHDR`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-2595 | `silver_ADEMPIERE.C_ALLOCATIONHDR` has one row per `C_ALLOCATIONHDR_ID`. | unique: not run |
| CON-4357 | `ADEMPIERE__C_ALLOCATIONHDR`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4358 | `ADEMPIERE__C_ALLOCATIONHDR`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4359 | `ADEMPIERE__C_ALLOCATIONHDR`.`REVERSAL_ID` references ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID". | relationships → ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID": not run |

## Error handling

- No row is dropped by a filter.
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_ALLOCATIONHDR` — [model page](../../target/silver/tables/adempiere__c_allocationhdr.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_allocationhdr-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
