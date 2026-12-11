---
title: "TR-467 ADEMPIERE__C_PAYMENTTRANSACTION"
order: 866
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e7e57c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-467 ADEMPIERE__C_PAYMENTTRANSACTION

|  |  |
|---|---|
| ID | TR-467 |
| Input | `bronze_idem_ADEMPIERE.C_PAYMENTTRANSACTION` (from [ADEMPIERE.C_PAYMENTTRANSACTION](../../source/tables/adempiere.c_paymenttransaction.md)) |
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
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISDELAYEDCAPTURE` = computed as `CASE "ISDELAYEDCAPTURE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISONLINE` = computed as `CASE "ISONLINE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISRECEIPT` = computed as `CASE "ISRECEIPT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISVOIDED` = computed as `CASE "ISVOIDED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `R_CVV2MATCH` = computed as `CASE "R_CVV2MATCH" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
19. (result) Pass through `A_CITY`, `A_COUNTRY`, `A_EMAIL`, `A_IDENT_DL`, `A_IDENT_SSN`, `A_NAME`, `A_STATE`, `A_STREET`, `A_ZIP`, `ACCOUNTNO`, `AD_CLIENT_ID`, `AD_ORG_ID` and 58 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-308 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`CREDITCARDTYPE`: accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V'] (from application code). | accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V']: not run |
| BR-309 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`R_AVSADDR`: accepted_values ['N', 'X', 'Y'] (from application code). | accepted_values ['N', 'X', 'Y']: not run |
| BR-310 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`R_AVSZIP`: accepted_values ['N', 'X', 'Y'] (from application code). | accepted_values ['N', 'X', 'Y']: not run |
| BR-311 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`TENDERTYPE`: accepted_values ['A', 'C', 'D', 'K', 'T', 'X'] (from application code). | accepted_values ['A', 'C', 'D', 'K', 'T', 'X']: not run |
| BR-312 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`TRXTYPE`: accepted_values ['A', 'C', 'D', 'F', 'S', 'V'] (from application code). | accepted_values ['A', 'C', 'D', 'F', 'S', 'V']: not run |
| CON-1319 | `silver_ADEMPIERE.C_PAYMENTTRANSACTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_CURRENCY_ID`, `C_PAYMENTTRANSACTION_ID`, `DATETRX`, `ISACTIVE`, `ISAPPROVED`, `ISDELAYEDCAPTURE`, `ISONLINE`, `ISRECEIPT`, `ISSELFSERVICE`, `ISVOIDED`, `PAYAMT`, `PROCESSED`, `TENDERTYPE`, `TRXTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (21 columns): not run 21 |
| CON-2163 | `silver_ADEMPIERE.C_PAYMENTTRANSACTION` has one row per `C_PAYMENTTRANSACTION_ID`. | unique: not run |
| CON-4351 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4352 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4353 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-4354 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4355 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_BP_BANKACCOUNT_ID` references ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID": not run |
| CON-4356 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4357 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_CASHBOOK_ID` references ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID". | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID": not run |
| CON-4358 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-4359 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_CONVERSIONTYPE_ID` references ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID". | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID": not run |
| CON-4360 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4361 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4362 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4363 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_PAYMENTBATCH_ID` references ADEMPIERE__C_PAYMENTBATCH."C_PAYMENTBATCH_ID". | relationships → ADEMPIERE__C_PAYMENTBATCH."C_PAYMENTBATCH_ID": not run |
| CON-4364 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_PAYMENTPROCESSOR_ID` references ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID". | relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID": not run |
| CON-4365 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| CON-4366 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_POSTENDERTYPE_ID` references ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID". | relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID": not run |
| CON-4367 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4368 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`REF_PAYMENTTRANSACTION_ID` references ADEMPIERE__C_PAYMENTTRANSACTION."C_PAYMENTTRANSACTION_ID". | relationships → ADEMPIERE__C_PAYMENTTRANSACTION."C_PAYMENTTRANSACTION_ID": not run |
| CON-4369 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4370 | `ADEMPIERE__C_PAYMENTTRANSACTION`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PAYMENTTRANSACTION_ID; rows deleted in the source (tombstones).
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PAYMENTTRANSACTION` — [model page](../../target/silver/tables/adempiere__c_paymenttransaction.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_paymenttransaction-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
