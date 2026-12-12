---
title: "TR-467 ADEMPIERE__C_PAYMENTTRANSACTION"
order: 866
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d23194
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-467 ADEMPIERE__C_PAYMENTTRANSACTION

How `silver_ADEMPIERE.C_PAYMENTTRANSACTION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-467 |
| Input | `bronze_idem_ADEMPIERE.C_PAYMENTTRANSACTION` (from [ADEMPIERE.C_PAYMENTTRANSACTION](../../source/data-model/c/c_paymenttransaction.md)) |
| Output | `silver_ADEMPIERE.C_PAYMENTTRANSACTION` — [model page](../../target/silver/tables/adempiere__c_paymenttransaction.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PAYMENTTRANSACTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PAYMENTTRANSACTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PAYMENTTRANSACTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 9 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISAPPROVED`, `ISDELAYEDCAPTURE`, `ISONLINE`, `ISRECEIPT`, `ISSELFSERVICE`, `ISVOIDED`, `R_CVV2MATCH`, `PROCESSED`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_CITY`, `A_COUNTRY`, `A_EMAIL`, `A_IDENT_DL`, `A_IDENT_SSN`, `A_NAME`, `A_STATE`, `A_STREET`, `A_ZIP`, `ACCOUNTNO`, `AD_CLIENT_ID`, `AD_ORG_ID` and 58 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1860 | `silver_ADEMPIERE.C_PAYMENTTRANSACTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_CURRENCY_ID`, `C_PAYMENTTRANSACTION_ID`, `DATETRX`, `ISACTIVE`, `ISAPPROVED`, `ISDELAYEDCAPTURE`, `ISONLINE`, `ISRECEIPT`, `ISSELFSERVICE`, `ISVOIDED`, `PAYAMT`, `PROCESSED`, `TENDERTYPE`, `TRXTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (21 columns): not run 21 |
| CON-2704 | `silver_ADEMPIERE.C_PAYMENTTRANSACTION` has one row per `C_PAYMENTTRANSACTION_ID`. | unique: not run |
| CON-308 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`CREDITCARDTYPE`: accepted values `A` Amex, `C` ATM, `D` Diners, `M` MasterCard, `N` Discover, `P` Purchase Card, `V` Visa (from application code). | accepted values `A` Amex, `C` ATM, `D` Diners, `M` MasterCard, `N` Discover, `P` Purchase Card, `V` Visa: not run |
| CON-309 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`R_AVSADDR`: accepted values `N` No Match, `X` Unavailable, `Y` Match (from application code). | accepted values `N` No Match, `X` Unavailable, `Y` Match: not run |
| CON-310 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`R_AVSZIP`: accepted values `N` No Match, `X` Unavailable, `Y` Match (from application code). | accepted values `N` No Match, `X` Unavailable, `Y` Match: not run |
| CON-311 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`TENDERTYPE`: accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash (from application code). | accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash: not run |
| CON-312 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`TRXTYPE`: accepted values `A` Authorization, `C` Credit (Payment), `D` Delayed Capture, `F` Voice Authorization, `S` Sales, `V` Void (from application code). | accepted values `A` Authorization, `C` Credit (Payment), `D` Delayed Capture, `F` Voice Authorization, `S` Sales, `V` Void: not run |

- **20 foreign key rules** of one kind, like `ADEMPIERE__C_PAYMENTTRANSACTION`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `C_ACTIVITY_ID`, `C_BANKACCOUNT_ID`, `C_BPARTNER_ID`, `C_BP_BANKACCOUNT_ID`, `C_CAMPAIGN_ID`, `C_CASHBOOK_ID`, `C_CHARGE_ID`, `C_CONVERSIONTYPE_ID`, `C_CURRENCY_ID`, `C_INVOICE_ID`, `C_ORDER_ID`, `C_PAYMENTBATCH_ID`, `C_PAYMENTPROCESSOR_ID`, `C_PAYMENT_ID`, `C_POSTENDERTYPE_ID`, `C_PROJECT_ID`, `REF_PAYMENTTRANSACTION_ID`, `USER1_ID`, `USER2_ID` (CON-4892 to CON-4911; tests: not run 20).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PAYMENTTRANSACTION_ID; rows deleted in the source (tombstones).
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PAYMENTTRANSACTION` — [model page](../../target/silver/tables/adempiere__c_paymenttransaction.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_paymenttransaction-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
