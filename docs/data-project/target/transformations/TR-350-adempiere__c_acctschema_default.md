---
title: "TR-350 ADEMPIERE__C_ACCTSCHEMA_DEFAULT"
order: 749
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9c23cf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-350 ADEMPIERE__C_ACCTSCHEMA_DEFAULT

How `silver_ADEMPIERE.C_ACCTSCHEMA_DEFAULT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-350 |
| Input | `bronze_idem_ADEMPIERE.C_ACCTSCHEMA_DEFAULT` (from [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/data-model/c/c_acctschema_default.md)) |
| Output | `silver_ADEMPIERE.C_ACCTSCHEMA_DEFAULT` — [model page](../../target/silver/tables/adempiere__c_acctschema_default.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ACCTSCHEMA_DEFAULT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ACCTSCHEMA_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ACCTSCHEMA_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `W_INVENTORY_ACCT`, `W_INVACTUALADJUST_ACCT`, `W_DIFFERENCES_ACCT`, `W_REVALUATION_ACCT`, `P_REVENUE_ACCT` and 70 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1743 | `silver_ADEMPIERE.C_ACCTSCHEMA_DEFAULT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `B_ASSET_ACCT`, `B_INTERESTEXP_ACCT`, `B_INTERESTREV_ACCT`, `B_INTRANSIT_ACCT`, `B_PAYMENTSELECT_ACCT`, `B_UNALLOCATEDCASH_ACCT`, `CH_EXPENSE_ACCT`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_PREPAYMENT_ACCT`, `C_RECEIVABLE_ACCT`, `ISACTIVE`, `NOTINVOICEDRECEIPTS_ACCT`, `PAYDISCOUNT_EXP_ACCT`, `PAYDISCOUNT_REV_ACCT`, `PJ_ASSET_ACCT`, `PJ_WIP_ACCT`, `P_ASSET_ACCT`, `P_COGS_ACCT`, `P_COSTADJUSTMENT_ACCT`, `P_EXPENSE_ACCT`, `P_INVENTORYCLEARING_ACCT`, `P_INVOICEPRICEVARIANCE_ACCT`, `P_PURCHASEPRICEVARIANCE_ACCT`, `P_REVENUE_ACCT`, `P_TRADEDISCOUNTGRANT_ACCT`, `P_TRADEDISCOUNTREC_ACCT`, `REALIZEDGAIN_ACCT`, `REALIZEDLOSS_ACCT`, `T_CREDIT_ACCT`, `T_DUE_ACCT`, `T_EXPENSE_ACCT`, `UNREALIZEDGAIN_ACCT`, `UNREALIZEDLOSS_ACCT`, `UPDATED`, `UPDATEDBY`, `V_LIABILITY_ACCT`, `V_PREPAYMENT_ACCT`, `WRITEOFF_ACCT`, `W_DIFFERENCES_ACCT` never NULL. | not_null (43 columns): not run 43 |
| CON-2587 | `silver_ADEMPIERE.C_ACCTSCHEMA_DEFAULT` has one row per `C_ACCTSCHEMA_ID`. | unique: not run |

- **75 foreign key rules** of one kind, like `ADEMPIERE__C_ACCTSCHEMA_DEFAULT`.`B_ASSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" on `B_ASSET_ACCT`, `B_EXPENSE_ACCT`, `B_INTERESTEXP_ACCT`, `B_INTERESTREV_ACCT`, `B_INTRANSIT_ACCT`, `B_PAYMENTSELECT_ACCT`, `B_REVALUATIONGAIN_ACCT`, `B_REVALUATIONLOSS_ACCT`, `B_SETTLEMENTGAIN_ACCT`, `B_SETTLEMENTLOSS_ACCT`, `B_UNALLOCATEDCASH_ACCT`, `B_UNIDENTIFIED_ACCT`, `CB_ASSET_ACCT`, `CB_CASHTRANSFER_ACCT`, `CB_DIFFERENCES_ACCT`, `CB_EXPENSE_ACCT`, `CB_RECEIPT_ACCT`, `CH_EXPENSE_ACCT`, `CH_REVENUE_ACCT`, `C_ACCTSCHEMA_ID`, `C_PREPAYMENT_ACCT`, `C_RECEIVABLE_ACCT`, `C_RECEIVABLE_SERVICES_ACCT`, `E_EXPENSE_ACCT`, `E_PREPAYMENT_ACCT`, `NOTINVOICEDRECEIPTS_ACCT`, `NOTINVOICEDRECEIVABLES_ACCT`, `NOTINVOICEDREVENUE_ACCT`, `PAYDISCOUNT_EXP_ACCT`, `PAYDISCOUNT_REV_ACCT`, `PJ_ASSET_ACCT`, `PJ_WIP_ACCT`, `P_ASSET_ACCT`, `P_AVERAGECOSTVARIANCE_ACCT`, `P_BURDEN_ACCT`, `P_COGS_ACCT`, `P_COSTADJUSTMENT_ACCT`, `P_COSTOFPRODUCTION_ACCT`, `P_EXPENSE_ACCT`, `P_FLOORSTOCK_ACCT`, `P_INVENTORYCLEARING_ACCT`, `P_INVOICEPRICEVARIANCE_ACCT`, `P_LABOR_ACCT`, `P_LANDEDCOSTCLEARING_ACCT`, `P_METHODCHANGEVARIANCE_ACCT`, `P_MIXVARIANCE_ACCT`, `P_OUTSIDEPROCESSING_ACCT`, `P_OVERHEAD_ACCT`, `P_PURCHASEPRICEVARIANCE_ACCT`, `P_RATEVARIANCE_ACCT`, `P_REVENUE_ACCT`, `P_SCRAP_ACCT`, `P_TRADEDISCOUNTGRANT_ACCT`, `P_TRADEDISCOUNTREC_ACCT`, `P_USAGEVARIANCE_ACCT`, `P_WIP_ACCT`, `REALIZEDGAIN_ACCT`, `REALIZEDLOSS_ACCT`, `T_CREDIT_ACCT`, `T_DUE_ACCT`, `T_EXPENSE_ACCT`, `T_LIABILITY_ACCT`, `T_RECEIVABLES_ACCT`, `UNEARNEDREVENUE_ACCT`, `UNREALIZEDGAIN_ACCT`, `UNREALIZEDLOSS_ACCT`, `V_LIABILITY_ACCT`, `V_LIABILITY_SERVICES_ACCT`, `V_PREPAYMENT_ACCT`, `WITHHOLDING_ACCT`, `WRITEOFF_ACCT`, `W_DIFFERENCES_ACCT`, `W_INVACTUALADJUST_ACCT`, `W_INVENTORY_ACCT`, `W_REVALUATION_ACCT` (CON-4236 to CON-4310; tests: not run 75).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ACCTSCHEMA_ID; rows deleted in the source (tombstones).
- 119 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ACCTSCHEMA_DEFAULT` — [model page](../../target/silver/tables/adempiere__c_acctschema_default.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_acctschema_default-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
