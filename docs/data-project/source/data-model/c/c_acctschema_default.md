---
title: "C_ACCTSCHEMA_DEFAULT"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.db5171
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_ACCTSCHEMA_DEFAULT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AcctSchema_Default`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_acctschema_id` | numeric(10,0) | PK | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `w_inventory_acct` | numeric(10,0) |  |  |  |  |  |  |
| `w_invactualadjust_acct` | numeric(10,0) |  |  |  |  |  |  |
| `w_differences_acct` | numeric(10,0) |  | yes | Warehouse Differences |  |  |  |
| `w_revaluation_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_revenue_acct` | numeric(10,0) |  | yes | Product Revenue |  |  |  |
| `p_expense_acct` | numeric(10,0) |  | yes | Product Expense |  |  |  |
| `p_asset_acct` | numeric(10,0) |  | yes | Product Asset |  |  |  |
| `p_purchasepricevariance_acct` | numeric(10,0) |  | yes | Purchase Price Variance |  |  |  |
| `p_invoicepricevariance_acct` | numeric(10,0) |  | yes | Invoice Price Variance |  |  |  |
| `p_tradediscountrec_acct` | numeric(10,0) |  | yes | Trade Discount Received |  |  |  |
| `p_tradediscountgrant_acct` | numeric(10,0) |  | yes | Trade Discount Granted |  |  |  |
| `p_cogs_acct` | numeric(10,0) |  | yes | Product COGS |  |  |  |
| `c_receivable_acct` | numeric(10,0) |  | yes | Customer Receivables |  |  |  |
| `c_prepayment_acct` | numeric(10,0) |  | yes | Customer Prepayment |  |  |  |
| `v_liability_acct` | numeric(10,0) |  | yes | Vendor Liability |  |  |  |
| `v_liability_services_acct` | numeric(10,0) |  |  | Vendor Service Liability |  |  |  |
| `v_prepayment_acct` | numeric(10,0) |  | yes | Vendor Prepayment |  |  |  |
| `paydiscount_exp_acct` | numeric(10,0) |  | yes | Payment Discount Expense |  |  |  |
| `writeoff_acct` | numeric(10,0) |  | yes | Write-off |  |  |  |
| `paydiscount_rev_acct` | numeric(10,0) |  | yes | Payment Discount Revenue |  |  |  |
| `unrealizedgain_acct` | numeric(10,0) |  | yes | Unrealized Gain Acct |  |  |  |
| `unrealizedloss_acct` | numeric(10,0) |  | yes | Unrealized Loss Acct |  |  |  |
| `realizedgain_acct` | numeric(10,0) |  | yes | Realized Gain Acct |  |  |  |
| `realizedloss_acct` | numeric(10,0) |  | yes | Realized Loss Acct |  |  |  |
| `withholding_acct` | numeric(10,0) |  |  |  |  |  |  |
| `e_prepayment_acct` | numeric(10,0) |  |  |  |  |  |  |
| `e_expense_acct` | numeric(10,0) |  |  |  |  |  |  |
| `pj_asset_acct` | numeric(10,0) |  | yes | Project Asset |  |  |  |
| `pj_wip_acct` | numeric(10,0) |  | yes | Work In Progress |  |  |  |
| `t_expense_acct` | numeric(10,0) |  | yes | Tax Expense |  |  |  |
| `t_liability_acct` | numeric(10,0) |  |  |  |  |  |  |
| `t_receivables_acct` | numeric(10,0) |  |  |  |  |  |  |
| `t_due_acct` | numeric(10,0) |  | yes | Tax Due |  |  |  |
| `t_credit_acct` | numeric(10,0) |  | yes | Tax Credit |  |  |  |
| `b_intransit_acct` | numeric(10,0) |  | yes | Bank In Transit |  |  |  |
| `b_asset_acct` | numeric(10,0) |  | yes | Bank Asset |  |  |  |
| `b_expense_acct` | numeric(10,0) |  |  |  |  |  |  |
| `b_interestrev_acct` | numeric(10,0) |  | yes | Bank Interest Revenue |  |  |  |
| `b_interestexp_acct` | numeric(10,0) |  | yes | Bank Interest Expense |  |  |  |
| `b_unidentified_acct` | numeric(10,0) |  |  |  |  |  |  |
| `b_unallocatedcash_acct` | numeric(10,0) |  | yes | Unallocated Cash |  |  |  |
| `b_paymentselect_acct` | numeric(10,0) |  | yes | Payment Selection |  |  |  |
| `b_settlementgain_acct` | numeric(10,0) |  |  |  |  |  |  |
| `b_settlementloss_acct` | numeric(10,0) |  |  |  |  |  |  |
| `b_revaluationgain_acct` | numeric(10,0) |  |  |  |  |  |  |
| `b_revaluationloss_acct` | numeric(10,0) |  |  |  |  |  |  |
| `ch_expense_acct` | numeric(10,0) |  | yes | Charge Account |  |  |  |
| `ch_revenue_acct` | numeric(10,0) |  |  |  |  |  |  |
| `unearnedrevenue_acct` | numeric(10,0) |  |  | Unearned Revenue |  |  |  |
| `notinvoicedreceivables_acct` | numeric(10,0) |  |  |  |  |  |  |
| `notinvoicedrevenue_acct` | numeric(10,0) |  |  |  |  |  |  |
| `notinvoicedreceipts_acct` | numeric(10,0) |  | yes | Not-invoiced Receipts |  |  |  |
| `cb_asset_acct` | numeric(10,0) |  |  | Cash Book Asset |  |  |  |
| `cb_cashtransfer_acct` | numeric(10,0) |  |  | Cash Transfer |  |  |  |
| `cb_differences_acct` | numeric(10,0) |  |  | Cash Book Differences |  |  |  |
| `cb_expense_acct` | numeric(10,0) |  |  | Cash Book Expense |  |  |  |
| `cb_receipt_acct` | numeric(10,0) |  |  | Cash Book Receipt |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `c_receivable_services_acct` | numeric(10,0) |  |  | Receivable Services |  |  |  |
| `p_inventoryclearing_acct` | numeric(10,0) |  | yes | Inventory Clearing |  |  |  |
| `p_costadjustment_acct` | numeric(10,0) |  | yes | Cost Adjustment |  |  |  |
| `p_wip_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_methodchangevariance_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_usagevariance_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_ratevariance_acct` | numeric(10,0) |  |  | Rate Variance |  |  |  |
| `p_mixvariance_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_floorstock_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_costofproduction_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_labor_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_burden_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_outsideprocessing_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_overhead_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_scrap_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_averagecostvariance_acct` | numeric(10,0) |  |  | Average Cost Variance |  |  |  |
| `c_acctschema_default_uu` | character varying(36) |  |  | C_AcctSchema_Default_UU |  |  |  |
| `p_landedcostclearing_acct` | numeric(10,0) |  |  | Landed Cost Clearing |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_acctschema_default.c_acctschema_default_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_acctschema_default.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_acctschema_default.ch_revenue_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ C_ACCTSCHEMA_DEFAULT : ""
  C_VALIDCOMBINATION ||--o{ C_ACCTSCHEMA_DEFAULT : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

205 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.P_RateVariance_Acct.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.c_acctschema_default.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
