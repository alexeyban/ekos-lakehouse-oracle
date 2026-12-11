---
title: "TR-461 ADEMPIERE__C_PAYMENT"
order: 860
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c01925
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-461 ADEMPIERE__C_PAYMENT

|  |  |
|---|---|
| ID | TR-461 |
| Input | `bronze_idem_ADEMPIERE.C_PAYMENT` (from [ADEMPIERE.C_PAYMENT](../../source/tables/adempiere.c_payment.md)) |
| Output | `silver_ADEMPIERE.C_PAYMENT` — [model page](../../target/silver/tables/adempiere__c_payment.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PAYMENT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISRECEIPT` = computed as `CASE "ISRECEIPT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISRECONCILED` = computed as `CASE "ISRECONCILED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISALLOCATED` = computed as `CASE "ISALLOCATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISONLINE` = computed as `CASE "ISONLINE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISOVERUNDERPAYMENT` = computed as `CASE "ISOVERUNDERPAYMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISDELAYEDCAPTURE` = computed as `CASE "ISDELAYEDCAPTURE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `R_CVV2MATCH` = computed as `CASE "R_CVV2MATCH" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISPREPAYMENT` = computed as `CASE "ISPREPAYMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISVOIDED` = computed as `CASE "ISVOIDED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISOVERRIDECURRENCYRATE` = computed as `CASE "ISOVERRIDECURRENCYRATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
21. (result) Pass through `C_PAYMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DATETRX`, `C_DOCTYPE_ID`, `TRXTYPE`, `C_BANKACCOUNT_ID` and 74 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-298 | `ADEMPIERE__C_PAYMENT`.`CREDITCARDTYPE`: accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V'] (from application code). | accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V']: not run |
| BR-299 | `ADEMPIERE__C_PAYMENT`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-300 | `ADEMPIERE__C_PAYMENT`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-301 | `ADEMPIERE__C_PAYMENT`.`R_AVSADDR`: accepted_values ['N', 'X', 'Y'] (from application code). | accepted_values ['N', 'X', 'Y']: not run |
| BR-302 | `ADEMPIERE__C_PAYMENT`.`R_AVSZIP`: accepted_values ['N', 'X', 'Y'] (from application code). | accepted_values ['N', 'X', 'Y']: not run |
| BR-303 | `ADEMPIERE__C_PAYMENT`.`TENDERTYPE`: accepted_values ['A', 'C', 'D', 'K', 'T', 'X'] (from application code). | accepted_values ['A', 'C', 'D', 'K', 'T', 'X']: not run |
| BR-304 | `ADEMPIERE__C_PAYMENT`.`TRXTYPE`: accepted_values ['A', 'C', 'D', 'F', 'S', 'V'] (from application code). | accepted_values ['A', 'C', 'D', 'F', 'S', 'V']: not run |
| CON-1313 | `silver_ADEMPIERE.C_PAYMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `C_DOCTYPE_ID`, `C_PAYMENT_ID`, `DATEACCT`, `DATETRX`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISALLOCATED`, `ISAPPROVED`, `ISDELAYEDCAPTURE`, `ISONLINE`, `ISOVERRIDECURRENCYRATE`, `ISOVERUNDERPAYMENT`, `ISPREPAYMENT`, `ISRECEIPT`, `ISRECONCILED`, `ISSELFSERVICE`, `ISVOIDED`, `PAYAMT`, `POSTED`, `PROCESSED`, `TENDERTYPE`, `TRXTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (31 columns): not run 31 |
| CON-2157 | `silver_ADEMPIERE.C_PAYMENT` has one row per `C_PAYMENT_ID`. | unique: not run |
| CON-4318 | `ADEMPIERE__C_PAYMENT`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4319 | `ADEMPIERE__C_PAYMENT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4320 | `ADEMPIERE__C_PAYMENT`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4321 | `ADEMPIERE__C_PAYMENT`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-4322 | `ADEMPIERE__C_PAYMENT`.`C_BANKTRANSFER_ID` references ADEMPIERE__C_BANKTRANSFER."C_BANKTRANSFER_ID". | relationships → ADEMPIERE__C_BANKTRANSFER."C_BANKTRANSFER_ID": not run |
| CON-4323 | `ADEMPIERE__C_PAYMENT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4324 | `ADEMPIERE__C_PAYMENT`.`C_BP_BANKACCOUNT_ID` references ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID": not run |
| CON-4325 | `ADEMPIERE__C_PAYMENT`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4326 | `ADEMPIERE__C_PAYMENT`.`C_CASHBOOK_ID` references ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID". | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID": not run |
| CON-4327 | `ADEMPIERE__C_PAYMENT`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-4328 | `ADEMPIERE__C_PAYMENT`.`C_CONVERSIONTYPE_ID` references ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID". | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID": not run |
| CON-4329 | `ADEMPIERE__C_PAYMENT`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4330 | `ADEMPIERE__C_PAYMENT`.`C_DEPOSITBATCH_ID` references ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID". | relationships → ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID": not run |
| CON-4331 | `ADEMPIERE__C_PAYMENT`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4332 | `ADEMPIERE__C_PAYMENT`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4333 | `ADEMPIERE__C_PAYMENT`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4334 | `ADEMPIERE__C_PAYMENT`.`C_PAYMENTBATCH_ID` references ADEMPIERE__C_PAYMENTBATCH."C_PAYMENTBATCH_ID". | relationships → ADEMPIERE__C_PAYMENTBATCH."C_PAYMENTBATCH_ID": not run |
| CON-4335 | `ADEMPIERE__C_PAYMENT`.`C_PAYMENTPROCESSOR_ID` references ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID". | relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID": not run |
| CON-4336 | `ADEMPIERE__C_PAYMENT`.`C_POSTENDERTYPE_ID` references ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID". | relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID": not run |
| CON-4337 | `ADEMPIERE__C_PAYMENT`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4338 | `ADEMPIERE__C_PAYMENT`.`REF_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| CON-4339 | `ADEMPIERE__C_PAYMENT`.`REVERSAL_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| CON-4340 | `ADEMPIERE__C_PAYMENT`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4341 | `ADEMPIERE__C_PAYMENT`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 56 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 7 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PAYMENT` — [model page](../../target/silver/tables/adempiere__c_payment.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_payment-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
