---
title: "TR-365 ADEMPIERE__C_BANKSTATEMENT"
order: 764
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.bafd04
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-365 ADEMPIERE__C_BANKSTATEMENT

How `silver_ADEMPIERE.C_BANKSTATEMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-365 |
| Input | `bronze_idem_ADEMPIERE.C_BANKSTATEMENT` (from [ADEMPIERE.C_BANKSTATEMENT](../../source/data-model/c/c_bankstatement.md)) |
| Output | `silver_ADEMPIERE.C_BANKSTATEMENT` — [model page](../../target/silver/tables/adempiere__c_bankstatement.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BANKSTATEMENT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISMANUAL`, `CREATEFROM`, `PROCESSING`, `PROCESSED`, `POSTED`, `ISAPPROVED`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_BANKSTATEMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_BANKACCOUNT_ID`, `NAME`, `DESCRIPTION`, `STATEMENTDATE`, `BEGINNINGBALANCE` and 14 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1758 | `silver_ADEMPIERE.C_BANKSTATEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BANKACCOUNT_ID`, `C_BANKSTATEMENT_ID`, `C_DOCTYPE_ID`, `DATEACCT`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ENDINGBALANCE`, `ISACTIVE`, `ISAPPROVED`, `ISMANUAL`, `NAME`, `POSTED`, `PROCESSED`, `STATEMENTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (21 columns): not run 21 |
| CON-240 | `ADEMPIERE__C_BANKSTATEMENT`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-241 | `ADEMPIERE__C_BANKSTATEMENT`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-2602 | `silver_ADEMPIERE.C_BANKSTATEMENT` has one row per `C_BANKSTATEMENT_ID`. | unique: not run |
| CON-4390 | `ADEMPIERE__C_BANKSTATEMENT`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-4391 | `ADEMPIERE__C_BANKSTATEMENT`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BANKSTATEMENT` — [model page](../../target/silver/tables/adempiere__c_bankstatement.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bankstatement-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
