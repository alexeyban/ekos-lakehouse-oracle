---
title: "TR-373 ADEMPIERE__C_BP_BANKACCOUNT"
order: 772
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.38af3f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-373 ADEMPIERE__C_BP_BANKACCOUNT

How `silver_ADEMPIERE.C_BP_BANKACCOUNT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-373 |
| Input | `bronze_idem_ADEMPIERE.C_BP_BANKACCOUNT` (from [ADEMPIERE.C_BP_BANKACCOUNT](../../source/data-model/c/c_bp_bankaccount.md)) |
| Output | `silver_ADEMPIERE.C_BP_BANKACCOUNT` — [model page](../../target/silver/tables/adempiere__c_bp_bankaccount.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BP_BANKACCOUNT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BP_BANKACCOUNT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BP_BANKACCOUNT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISACH` = computed as `CASE "ISACH" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_BP_BANKACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `UPDATED`, `CREATEDBY`, `UPDATEDBY`, `C_BPARTNER_ID`, `C_BANK_ID`, `BANKACCOUNTTYPE`, `ROUTINGNO`, `ACCOUNTNO` and 22 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1766 | `silver_ADEMPIERE.C_BP_BANKACCOUNT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BP_BANKACCOUNT_ID`, `ISACH`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-253 | `ADEMPIERE__C_BP_BANKACCOUNT`.`BANKACCOUNTTYPE`: accepted values `B` Cash, `C` Checking, `D` Card, `S` Savings (from application code). | accepted values `B` Cash, `C` Checking, `D` Card, `S` Savings: not run |
| CON-254 | `ADEMPIERE__C_BP_BANKACCOUNT`.`BPBANKACCTUSE`: accepted values `B` Both, `D` Direct Debit, `N` None, `T` Direct Deposit (from application code). | accepted values `B` Both, `D` Direct Debit, `N` None, `T` Direct Deposit: not run |
| CON-255 | `ADEMPIERE__C_BP_BANKACCOUNT`.`CREDITCARDTYPE`: accepted values `A` Amex, `C` ATM, `D` Diners, `M` MasterCard, `N` Discover, `P` Purchase Card, `V` Visa (from application code). | accepted values `A` Amex, `C` ATM, `D` Diners, `M` MasterCard, `N` Discover, `P` Purchase Card, `V` Visa: not run |
| CON-256 | `ADEMPIERE__C_BP_BANKACCOUNT`.`R_AVSADDR`: accepted values `N` No Match, `X` Unavailable, `Y` Match (from application code). | accepted values `N` No Match, `X` Unavailable, `Y` Match: not run |
| CON-257 | `ADEMPIERE__C_BP_BANKACCOUNT`.`R_AVSZIP`: accepted values `N` No Match, `X` Unavailable, `Y` Match (from application code). | accepted values `N` No Match, `X` Unavailable, `Y` Match: not run |
| CON-2610 | `silver_ADEMPIERE.C_BP_BANKACCOUNT` has one row per `C_BP_BANKACCOUNT_ID`. | unique: not run |
| CON-4438 | `ADEMPIERE__C_BP_BANKACCOUNT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4439 | `ADEMPIERE__C_BP_BANKACCOUNT`.`C_BANK_ID` references ADEMPIERE__C_BANK."C_BANK_ID". | relationships → ADEMPIERE__C_BANK."C_BANK_ID": not run |
| CON-4440 | `ADEMPIERE__C_BP_BANKACCOUNT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4441 | `ADEMPIERE__C_BP_BANKACCOUNT`.`C_PAYMENTPROCESSOR_ID` references ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID". | relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BP_BANKACCOUNT_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BP_BANKACCOUNT` — [model page](../../target/silver/tables/adempiere__c_bp_bankaccount.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bp_bankaccount-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
