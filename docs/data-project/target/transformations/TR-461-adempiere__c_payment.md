---
title: "TR-461 ADEMPIERE__C_PAYMENT"
order: 860
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.36520f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-461 ADEMPIERE__C_PAYMENT

How `silver_ADEMPIERE.C_PAYMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-461 |
| Input | `bronze_idem_ADEMPIERE.C_PAYMENT` (from [ADEMPIERE.C_PAYMENT](../../source/data-model/c/c_payment.md)) |
| Output | `silver_ADEMPIERE.C_PAYMENT` — [model page](../../target/silver/tables/adempiere__c_payment.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PAYMENT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 16 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISRECEIPT`, `ISAPPROVED`, `PROCESSING`, `ISRECONCILED`, `ISALLOCATED`, `ISONLINE`, `PROCESSED`, `POSTED`, `ISOVERUNDERPAYMENT`, `ISSELFSERVICE`, `ISDELAYEDCAPTURE`, `R_CVV2MATCH`, `ISPREPAYMENT`, `ISVOIDED`, `ISOVERRIDECURRENCYRATE`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_PAYMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DATETRX`, `C_DOCTYPE_ID`, `TRXTYPE`, `C_BANKACCOUNT_ID` and 74 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1854 | `silver_ADEMPIERE.C_PAYMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `C_DOCTYPE_ID`, `C_PAYMENT_ID`, `DATEACCT`, `DATETRX`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISALLOCATED`, `ISAPPROVED`, `ISDELAYEDCAPTURE`, `ISONLINE`, `ISOVERRIDECURRENCYRATE`, `ISOVERUNDERPAYMENT`, `ISPREPAYMENT`, `ISRECEIPT`, `ISRECONCILED`, `ISSELFSERVICE`, `ISVOIDED`, `PAYAMT`, `POSTED`, `PROCESSED`, `TENDERTYPE`, `TRXTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (31 columns): not run 31 |
| CON-2698 | `silver_ADEMPIERE.C_PAYMENT` has one row per `C_PAYMENT_ID`. | unique: not run |
| CON-298 | `ADEMPIERE__C_PAYMENT`.`CREDITCARDTYPE`: accepted values `A` Amex, `C` ATM, `D` Diners, `M` MasterCard, `N` Discover, `P` Purchase Card, `V` Visa (from application code). | accepted values `A` Amex, `C` ATM, `D` Diners, `M` MasterCard, `N` Discover, `P` Purchase Card, `V` Visa: not run |
| CON-299 | `ADEMPIERE__C_PAYMENT`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-300 | `ADEMPIERE__C_PAYMENT`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-301 | `ADEMPIERE__C_PAYMENT`.`R_AVSADDR`: accepted values `N` No Match, `X` Unavailable, `Y` Match (from application code). | accepted values `N` No Match, `X` Unavailable, `Y` Match: not run |
| CON-302 | `ADEMPIERE__C_PAYMENT`.`R_AVSZIP`: accepted values `N` No Match, `X` Unavailable, `Y` Match (from application code). | accepted values `N` No Match, `X` Unavailable, `Y` Match: not run |
| CON-303 | `ADEMPIERE__C_PAYMENT`.`TENDERTYPE`: accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash (from application code). | accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash: not run |
| CON-304 | `ADEMPIERE__C_PAYMENT`.`TRXTYPE`: accepted values `A` Authorization, `C` Credit (Payment), `D` Delayed Capture, `F` Voice Authorization, `S` Sales, `V` Void (from application code). | accepted values `A` Authorization, `C` Credit (Payment), `D` Delayed Capture, `F` Voice Authorization, `S` Sales, `V` Void: not run |

- **24 foreign key rules** of one kind, like `ADEMPIERE__C_PAYMENT`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_ORG_ID`, `C_ACTIVITY_ID`, `C_BANKACCOUNT_ID`, `C_BANKTRANSFER_ID`, `C_BPARTNER_ID`, `C_BP_BANKACCOUNT_ID`, `C_CAMPAIGN_ID`, `C_CASHBOOK_ID`, `C_CHARGE_ID`, `C_CONVERSIONTYPE_ID`, `C_CURRENCY_ID`, `C_DEPOSITBATCH_ID`, `C_DOCTYPE_ID`, `C_INVOICE_ID`, `C_ORDER_ID`, `C_PAYMENTBATCH_ID`, `C_PAYMENTPROCESSOR_ID`, `C_POSTENDERTYPE_ID`, `C_PROJECT_ID`, `REF_PAYMENT_ID`, `REVERSAL_ID`, `USER1_ID`, `USER2_ID` (CON-4859 to CON-4882; tests: not run 24).

## Error handling

- No row is dropped by a filter.
- 56 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 7 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PAYMENT` — [model page](../../target/silver/tables/adempiere__c_payment.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_payment-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
