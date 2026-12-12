---
title: "TR-562 ADEMPIERE__GL_JOURNAL"
order: 961
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9ea13f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-562 ADEMPIERE__GL_JOURNAL

How `silver_ADEMPIERE.GL_JOURNAL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-562 |
| Input | `bronze_idem_ADEMPIERE.GL_JOURNAL` (from [ADEMPIERE.GL_JOURNAL](../../source/data-model/gl/gl_journal.md)) |
| Output | `silver_ADEMPIERE.GL_JOURNAL` — [model page](../../target/silver/tables/adempiere__gl_journal.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_JOURNAL`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 6 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISAPPROVED`, `ISPRINTED`, `PROCESSING`, `PROCESSED`, `POSTED`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `GL_JOURNAL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_ACCTSCHEMA_ID`, `C_DOCTYPE_ID`, `DOCUMENTNO`, `DOCSTATUS`, `DOCACTION` and 18 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1954 | `silver_ADEMPIERE.GL_JOURNAL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `CURRENCYRATE`, `C_ACCTSCHEMA_ID`, `C_CONVERSIONTYPE_ID`, `C_DOCTYPE_ID`, `C_PERIOD_ID`, `DATEACCT`, `DATEDOC`, `DESCRIPTION`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `GL_CATEGORY_ID`, `GL_JOURNAL_ID`, `ISACTIVE`, `ISAPPROVED`, `ISPRINTED`, `POSTED`, `POSTINGTYPE`, `TOTALCR`, `TOTALDR`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (26 columns): not run 26 |
| CON-2797 | `silver_ADEMPIERE.GL_JOURNAL` has one row per `GL_JOURNAL_ID`. | unique: not run |
| CON-356 | `ADEMPIERE__GL_JOURNAL`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-357 | `ADEMPIERE__GL_JOURNAL`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-358 | `ADEMPIERE__GL_JOURNAL`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |

- **9 foreign key rules** of one kind, like `ADEMPIERE__GL_JOURNAL`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" on `C_ACCTSCHEMA_ID`, `C_CONVERSIONTYPE_ID`, `C_CURRENCY_ID`, `C_DOCTYPE_ID`, `C_PERIOD_ID`, `GL_BUDGET_ID`, `GL_CATEGORY_ID`, `GL_JOURNALBATCH_ID`, `REVERSAL_ID` (CON-5303 to CON-5311; tests: not run 9).

## Error handling

- No row is dropped by a filter.
- 36 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.GL_JOURNAL` — [model page](../../target/silver/tables/adempiere__gl_journal.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__gl_journal-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
