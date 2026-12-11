---
title: "ADEMPIERE__C_ACCTSCHEMA_DEFAULT"
order: 549
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.b536cd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_ACCTSCHEMA_DEFAULT

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../../source/tables/adempiere.c_acctschema_default.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ACCTSCHEMA_DEFAULT` |
| Relation | `silver_ADEMPIERE.C_ACCTSCHEMA_DEFAULT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ACCTSCHEMA_DEFAULT.sql` |
| Materialized | table |
| Key | C_ACCTSCHEMA_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_ACCTSCHEMA_ID` | `bigint` |  | unique, not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."c_acctschema_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.AD_CLIENT_ID](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.AD_ORG_ID](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.ISACTIVE](../../../source/tables/adempiere.c_acctschema_default.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.CREATED](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.CREATEDBY](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.UPDATED](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.UPDATEDBY](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."updatedby"` |
| `W_INVENTORY_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.W_INVENTORY_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."w_inventory_acct"` |
| `W_INVACTUALADJUST_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.W_INVACTUALADJUST_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."w_invactualadjust_acct"` |
| `W_DIFFERENCES_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.W_DIFFERENCES_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."w_differences_acct"` |
| `W_REVALUATION_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.W_REVALUATION_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."w_revaluation_acct"` |
| `P_REVENUE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_REVENUE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_revenue_acct"` |
| `P_EXPENSE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_EXPENSE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_expense_acct"` |
| `P_ASSET_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_ASSET_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_asset_acct"` |
| `P_PURCHASEPRICEVARIANCE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_PURCHASEPRICEVARIANCE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_purchasepricevariance_acct"` |
| `P_INVOICEPRICEVARIANCE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_INVOICEPRICEVARIANCE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_invoicepricevariance_acct"` |
| `P_TRADEDISCOUNTREC_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_TRADEDISCOUNTREC_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_tradediscountrec_acct"` |
| `P_TRADEDISCOUNTGRANT_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_TRADEDISCOUNTGRANT_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_tradediscountgrant_acct"` |
| `P_COGS_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_COGS_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_cogs_acct"` |
| `C_RECEIVABLE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.C_RECEIVABLE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."c_receivable_acct"` |
| `C_PREPAYMENT_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.C_PREPAYMENT_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."c_prepayment_acct"` |
| `V_LIABILITY_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.V_LIABILITY_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."v_liability_acct"` |
| `V_LIABILITY_SERVICES_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.V_LIABILITY_SERVICES_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."v_liability_services_acct"` |
| `V_PREPAYMENT_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.V_PREPAYMENT_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."v_prepayment_acct"` |
| `PAYDISCOUNT_EXP_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.PAYDISCOUNT_EXP_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."paydiscount_exp_acct"` |
| `WRITEOFF_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.WRITEOFF_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."writeoff_acct"` |
| `PAYDISCOUNT_REV_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.PAYDISCOUNT_REV_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."paydiscount_rev_acct"` |
| `UNREALIZEDGAIN_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.UNREALIZEDGAIN_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."unrealizedgain_acct"` |
| `UNREALIZEDLOSS_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.UNREALIZEDLOSS_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."unrealizedloss_acct"` |
| `REALIZEDGAIN_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.REALIZEDGAIN_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."realizedgain_acct"` |
| `REALIZEDLOSS_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.REALIZEDLOSS_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."realizedloss_acct"` |
| `WITHHOLDING_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.WITHHOLDING_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."withholding_acct"` |
| `E_PREPAYMENT_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.E_PREPAYMENT_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."e_prepayment_acct"` |
| `E_EXPENSE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.E_EXPENSE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."e_expense_acct"` |
| `PJ_ASSET_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.PJ_ASSET_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."pj_asset_acct"` |
| `PJ_WIP_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.PJ_WIP_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."pj_wip_acct"` |
| `T_EXPENSE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.T_EXPENSE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."t_expense_acct"` |
| `T_LIABILITY_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.T_LIABILITY_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."t_liability_acct"` |
| `T_RECEIVABLES_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.T_RECEIVABLES_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."t_receivables_acct"` |
| `T_DUE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.T_DUE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."t_due_acct"` |
| `T_CREDIT_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.T_CREDIT_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."t_credit_acct"` |
| `B_INTRANSIT_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.B_INTRANSIT_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."b_intransit_acct"` |
| `B_ASSET_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.B_ASSET_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."b_asset_acct"` |
| `B_EXPENSE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.B_EXPENSE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."b_expense_acct"` |
| `B_INTERESTREV_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.B_INTERESTREV_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."b_interestrev_acct"` |
| `B_INTERESTEXP_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.B_INTERESTEXP_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."b_interestexp_acct"` |
| `B_UNIDENTIFIED_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.B_UNIDENTIFIED_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."b_unidentified_acct"` |
| `B_UNALLOCATEDCASH_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.B_UNALLOCATEDCASH_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."b_unallocatedcash_acct"` |
| `B_PAYMENTSELECT_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.B_PAYMENTSELECT_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."b_paymentselect_acct"` |
| `B_SETTLEMENTGAIN_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.B_SETTLEMENTGAIN_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."b_settlementgain_acct"` |
| `B_SETTLEMENTLOSS_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.B_SETTLEMENTLOSS_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."b_settlementloss_acct"` |
| `B_REVALUATIONGAIN_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.B_REVALUATIONGAIN_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."b_revaluationgain_acct"` |
| `B_REVALUATIONLOSS_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.B_REVALUATIONLOSS_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."b_revaluationloss_acct"` |
| `CH_EXPENSE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.CH_EXPENSE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."ch_expense_acct"` |
| `CH_REVENUE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.CH_REVENUE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."ch_revenue_acct"` |
| `UNEARNEDREVENUE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.UNEARNEDREVENUE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."unearnedrevenue_acct"` |
| `NOTINVOICEDRECEIVABLES_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.NOTINVOICEDRECEIVABLES_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."notinvoicedreceivables_acct"` |
| `NOTINVOICEDREVENUE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.NOTINVOICEDREVENUE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."notinvoicedrevenue_acct"` |
| `NOTINVOICEDRECEIPTS_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.NOTINVOICEDRECEIPTS_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."notinvoicedreceipts_acct"` |
| `CB_ASSET_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.CB_ASSET_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."cb_asset_acct"` |
| `CB_CASHTRANSFER_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.CB_CASHTRANSFER_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."cb_cashtransfer_acct"` |
| `CB_DIFFERENCES_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.CB_DIFFERENCES_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."cb_differences_acct"` |
| `CB_EXPENSE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.CB_EXPENSE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."cb_expense_acct"` |
| `CB_RECEIPT_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.CB_RECEIPT_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."cb_receipt_acct"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.PROCESSING](../../../source/tables/adempiere.c_acctschema_default.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_RECEIVABLE_SERVICES_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.C_RECEIVABLE_SERVICES_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."c_receivable_services_acct"` |
| `P_INVENTORYCLEARING_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_INVENTORYCLEARING_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_inventoryclearing_acct"` |
| `P_COSTADJUSTMENT_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_COSTADJUSTMENT_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_costadjustment_acct"` |
| `P_WIP_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_WIP_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_wip_acct"` |
| `P_METHODCHANGEVARIANCE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_METHODCHANGEVARIANCE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_methodchangevariance_acct"` |
| `P_USAGEVARIANCE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_USAGEVARIANCE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_usagevariance_acct"` |
| `P_RATEVARIANCE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_RATEVARIANCE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_ratevariance_acct"` |
| `P_MIXVARIANCE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_MIXVARIANCE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_mixvariance_acct"` |
| `P_FLOORSTOCK_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_FLOORSTOCK_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_floorstock_acct"` |
| `P_COSTOFPRODUCTION_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_COSTOFPRODUCTION_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_costofproduction_acct"` |
| `P_LABOR_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_LABOR_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_labor_acct"` |
| `P_BURDEN_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_BURDEN_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_burden_acct"` |
| `P_OUTSIDEPROCESSING_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_OUTSIDEPROCESSING_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_outsideprocessing_acct"` |
| `P_OVERHEAD_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_OVERHEAD_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_overhead_acct"` |
| `P_SCRAP_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_SCRAP_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_scrap_acct"` |
| `P_AVERAGECOSTVARIANCE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_AVERAGECOSTVARIANCE_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_averagecostvariance_acct"` |
| `C_ACCTSCHEMA_DEFAULT_UU` | `varchar` |  |  | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.C_ACCTSCHEMA_DEFAULT_UU](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."c_acctschema_default_uu"` |
| `P_LANDEDCOSTCLEARING_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT.P_LANDEDCOSTCLEARING_ACCT](../../../source/tables/adempiere.c_acctschema_default.md) | `latest."p_landedcostclearing_acct"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_ACCTSCHEMA_ID` | unique | primary-key | the source's primary key | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_DEFAULT | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `W_INVENTORY_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_WINVENTORY_CSCHEMADEFAULT | — |
| `W_INVACTUALADJUST_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_WINVACTUALADJUST_CSCHEMADEF | — |
| `W_DIFFERENCES_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `W_DIFFERENCES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_WDIFFERENCES_CSCHEMADEFAULT | — |
| `W_REVALUATION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_WREVALUATION_CSCHEMADEFAULT | — |
| `P_REVENUE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_REVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PREVENUE_CSCHEMADEFAULT | — |
| `P_EXPENSE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_EXPENSE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PEXPENSE_CSCHEMADEFAULT | — |
| `P_ASSET_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_ASSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PASSET_CSCHEMADEFAULT | — |
| `P_PURCHASEPRICEVARIANCE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_PURCHASEPRICEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PPURCHASEPV_CSCHEMADEFAULT | — |
| `P_INVOICEPRICEVARIANCE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_INVOICEPRICEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PINVOICEPV_CSCHEMADEFAULT | — |
| `P_TRADEDISCOUNTREC_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_TRADEDISCOUNTREC_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PTDISCOUNTREC_CSCHEMADEFAUL | — |
| `P_TRADEDISCOUNTGRANT_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_TRADEDISCOUNTGRANT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PTDISCOUNTGRANT_CSCHEMADEFA | — |
| `P_COGS_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_COGS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PCOGS_CSCHEMADEFAULT | — |
| `C_RECEIVABLE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `C_RECEIVABLE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CRECEIVABLE_CSCHEMADEFAULT | — |
| `C_PREPAYMENT_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `C_PREPAYMENT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CPREPAYMENT_CSCHEMADEFAULT | — |
| `V_LIABILITY_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `V_LIABILITY_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_VLIABILITY_CSCHEMADEFAULT | — |
| `V_LIABILITY_SERVICES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_VLIABILITYSERVICES_CSCHEMAD | — |
| `V_PREPAYMENT_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `V_PREPAYMENT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_VPREPAYMENT_CSCHEMADEFAULT | — |
| `PAYDISCOUNT_EXP_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `PAYDISCOUNT_EXP_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PAYDISCOUNTEXP_CSCHEMADEFAU | — |
| `WRITEOFF_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `WRITEOFF_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_WRITEOFF_CSCHEMADEFAULT | — |
| `PAYDISCOUNT_REV_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `PAYDISCOUNT_REV_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PAYDISCOUNTREV_CSCHEMADEFAU | — |
| `UNREALIZEDGAIN_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `UNREALIZEDGAIN_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_UNREALIZEDGAIN_CSCHEMADEFAU | — |
| `UNREALIZEDLOSS_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `UNREALIZEDLOSS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_UNREALIZEDLOSS_CSCHEMADEFAU | — |
| `REALIZEDGAIN_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `REALIZEDGAIN_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_REALIZEDGAIN_CSCHEMADEFAULT | — |
| `REALIZEDLOSS_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `REALIZEDLOSS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_REALIZEDLOSS_CSCHEMADEFAULT | — |
| `WITHHOLDING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_WITHHOLDING_CSCHEMADEFAULT | — |
| `E_PREPAYMENT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_EPREPAYMENT_CSCHEMADEFAULT | — |
| `E_EXPENSE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_EEXPENSE_CSCHEMADEFAULT | — |
| `PJ_ASSET_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `PJ_ASSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PJASSET_CSCHEMADEFAULT | — |
| `PJ_WIP_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `PJ_WIP_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PJWIP_CSCHEMADEFAULT | — |
| `T_EXPENSE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `T_EXPENSE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_TEXPENSE_CSCHEMADEFAULT | — |
| `T_LIABILITY_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_TLIABILITY_CSCHEMADEFAULT | — |
| `T_RECEIVABLES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_TREC_CSCHEMADEFAULT | — |
| `T_DUE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `T_DUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_TDUE_CSCHEMADEFAULT | — |
| `T_CREDIT_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `T_CREDIT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_TCREDIT_CSCHEMADEFAULT | — |
| `B_INTRANSIT_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `B_INTRANSIT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BINTRANSIT_CSCHEMADEFAULT | — |
| `B_ASSET_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `B_ASSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BASSET_CSCHEMADEFAULT | — |
| `B_EXPENSE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BEXPENSE_CSCHEMADEFAULT | — |
| `B_INTERESTREV_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `B_INTERESTREV_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BINTERESTREV_CSCHEMADEFAULT | — |
| `B_INTERESTEXP_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `B_INTERESTEXP_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BINTERESTEXP_CSCHEMADEFAULT | — |
| `B_UNIDENTIFIED_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BUNIDENTIFIED_CSCHEMADEFAUL | — |
| `B_UNALLOCATEDCASH_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `B_UNALLOCATEDCASH_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BUNALLOCATEDCASH_CSCHEMADEF | — |
| `B_PAYMENTSELECT_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `B_PAYMENTSELECT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BPAYMENTSELECT_CSCHEMADEFAU | — |
| `B_SETTLEMENTGAIN_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BSETTLEMENTGAIN_CSCHEMADEFA | — |
| `B_SETTLEMENTLOSS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BSETTLEMENTLOSS_CSCHEMADEFA | — |
| `B_REVALUATIONGAIN_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BREVALUATIONGAIN_CSCHEMADEF | — |
| `B_REVALUATIONLOSS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BREVALUATIONLOSS_CSCHEMADEF | — |
| `CH_EXPENSE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `CH_EXPENSE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CHEXPENSE_CSCHEMADEFAULT | — |
| `CH_REVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key CHREVENUE_CACCTSCHEMADEFAULT | — |
| `UNEARNEDREVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_UNEARNEDREVENUE_CSCHEMADEFA | — |
| `NOTINVOICEDRECEIVABLES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_NOTINVOICEDREC_CSCHEMADEFAU | — |
| `NOTINVOICEDREVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_NOTINVOICEDREVENUE_CSCHEMAD | — |
| `NOTINVOICEDRECEIPTS_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `NOTINVOICEDRECEIPTS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_NOTINVOICEDRECEIPTS_CSCHEMA | — |
| `CB_ASSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CBASSET_CSCHEMADEFAULT | — |
| `CB_CASHTRANSFER_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CBCASHTRANSFER_CSCHEMADEFAU | — |
| `CB_DIFFERENCES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CBDIFFERENCES_CSCHEMADEFAUL | — |
| `CB_EXPENSE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CBEXPENSE_CSCHEMADEFAULT | — |
| `CB_RECEIPT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CBRECEIPT_CSCHEMADEFAULT | — |
| `C_RECEIVABLE_SERVICES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key CRECEIVABLESERVICES_CACCTSCHEM | — |
| `P_INVENTORYCLEARING_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_INVENTORYCLEARING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PINVENTORYCLEARING_CACCTSCHEMA | — |
| `P_COSTADJUSTMENT_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_COSTADJUSTMENT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PCOSTADJUSTMENT_CACCTSCHEMADEF | — |
| `P_WIP_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PWIP_CACCTSCHEMADEFAULT | — |
| `P_METHODCHANGEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PMETHODCHANGEVARIANCE_CACCTSCH | — |
| `P_USAGEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PUSAGEVARIANCE_CACCTSCHEMADEFA | — |
| `P_RATEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PRATEVARIANCE_CACCTSCHEMADEFAU | — |
| `P_MIXVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PMIXVARIANCE_CACCTSCHEMADEFAUL | — |
| `P_FLOORSTOCK_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PFLOORSTOCK_CACCTSCHEMADEFAULT | — |
| `P_COSTOFPRODUCTION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PCOSTOFPRODUCTION_CACCTSCHEMAD | — |
| `P_LABOR_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PLABOR_CACCTSCHEMADEFAULT | — |
| `P_BURDEN_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PBURDEN_CACCTSCHEMADEFAULT | — |
| `P_OUTSIDEPROCESSING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key POUTSIDEPROCESSING_CACCTSCHEMA | — |
| `P_OVERHEAD_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key POVERHEAD_CACCTSCHEMADEFAULT | — |
| `P_SCRAP_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PSCRAP_CACCTSCHEMADEFAULT | — |
| `P_AVERAGECOSTVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PAVERAGECOSTVARIANCE_CACCTSCHE | — |
| `P_LANDEDCOSTCLEARING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PLANDEDCOSTCLEARINGVC_CACCTSCH | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ACCTSCHEMA_DEFAULT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ACCTSCHEMA_DEFAULT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ACCTSCHEMA_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_ACCTSCHEMA_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "W_INVENTORY_ACCT",
    "W_INVACTUALADJUST_ACCT",
    "W_DIFFERENCES_ACCT",
    "W_REVALUATION_ACCT",
    "P_REVENUE_ACCT",
    "P_EXPENSE_ACCT",
    "P_ASSET_ACCT",
    "P_PURCHASEPRICEVARIANCE_ACCT",
    "P_INVOICEPRICEVARIANCE_ACCT",
    "P_TRADEDISCOUNTREC_ACCT",
    "P_TRADEDISCOUNTGRANT_ACCT",
    "P_COGS_ACCT",
    "C_RECEIVABLE_ACCT",
    "C_PREPAYMENT_ACCT",
    "V_LIABILITY_ACCT",
    "V_LIABILITY_SERVICES_ACCT",
    "V_PREPAYMENT_ACCT",
    "PAYDISCOUNT_EXP_ACCT",
    "WRITEOFF_ACCT",
    "PAYDISCOUNT_REV_ACCT",
    "UNREALIZEDGAIN_ACCT",
    "UNREALIZEDLOSS_ACCT",
    "REALIZEDGAIN_ACCT",
    "REALIZEDLOSS_ACCT",
    "WITHHOLDING_ACCT",
    "E_PREPAYMENT_ACCT",
    "E_EXPENSE_ACCT",
    "PJ_ASSET_ACCT",
    "PJ_WIP_ACCT",
    "T_EXPENSE_ACCT",
    "T_LIABILITY_ACCT",
    "T_RECEIVABLES_ACCT",
    "T_DUE_ACCT",
    "T_CREDIT_ACCT",
    "B_INTRANSIT_ACCT",
    "B_ASSET_ACCT",
    "B_EXPENSE_ACCT",
    "B_INTERESTREV_ACCT",
    "B_INTERESTEXP_ACCT",
    "B_UNIDENTIFIED_ACCT",
    "B_UNALLOCATEDCASH_ACCT",
    "B_PAYMENTSELECT_ACCT",
    "B_SETTLEMENTGAIN_ACCT",
    "B_SETTLEMENTLOSS_ACCT",
    "B_REVALUATIONGAIN_ACCT",
    "B_REVALUATIONLOSS_ACCT",
    "CH_EXPENSE_ACCT",
    "CH_REVENUE_ACCT",
    "UNEARNEDREVENUE_ACCT",
    "NOTINVOICEDRECEIVABLES_ACCT",
    "NOTINVOICEDREVENUE_ACCT",
    "NOTINVOICEDRECEIPTS_ACCT",
    "CB_ASSET_ACCT",
    "CB_CASHTRANSFER_ACCT",
    "CB_DIFFERENCES_ACCT",
    "CB_EXPENSE_ACCT",
    "CB_RECEIPT_ACCT",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "C_RECEIVABLE_SERVICES_ACCT",
    "P_INVENTORYCLEARING_ACCT",
    "P_COSTADJUSTMENT_ACCT",
    "P_WIP_ACCT",
    "P_METHODCHANGEVARIANCE_ACCT",
    "P_USAGEVARIANCE_ACCT",
    "P_RATEVARIANCE_ACCT",
    "P_MIXVARIANCE_ACCT",
    "P_FLOORSTOCK_ACCT",
    "P_COSTOFPRODUCTION_ACCT",
    "P_LABOR_ACCT",
    "P_BURDEN_ACCT",
    "P_OUTSIDEPROCESSING_ACCT",
    "P_OVERHEAD_ACCT",
    "P_SCRAP_ACCT",
    "P_AVERAGECOSTVARIANCE_ACCT",
    "C_ACCTSCHEMA_DEFAULT_UU",
    "P_LANDEDCOSTCLEARING_ACCT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
