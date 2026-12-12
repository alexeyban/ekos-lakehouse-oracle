---
title: "C_ACCTSCHEMA_DEFAULT"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ec0ecf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ACCTSCHEMA_DEFAULT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AcctSchema_Default`, access level 2 - Client.

## Columns

84 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | yes | Rules for accounting |
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `w_inventory_acct` |  | numeric(10,0) |  |  |
| `w_invactualadjust_acct` |  | numeric(10,0) |  |  |
| `w_differences_acct` | Warehouse Differences | numeric(10,0) | yes | Warehouse Differences Account |
| `w_revaluation_acct` |  | numeric(10,0) |  |  |
| `p_revenue_acct` | Product Revenue | numeric(10,0) | yes | Account for Product Revenue (Sales Account) |
| `p_expense_acct` | Product Expense | numeric(10,0) | yes | Account for Product Expense |
| `p_asset_acct` | Product Asset | numeric(10,0) | yes | Account for Product Asset (Inventory) |
| `p_purchasepricevariance_acct` | Purchase Price Variance | numeric(10,0) | yes | Difference between Standard Cost and Purchase Price (PPV) |
| `p_invoicepricevariance_acct` | Invoice Price Variance | numeric(10,0) | yes | Difference between Costs and Invoice Price (IPV) |
| `p_tradediscountrec_acct` | Trade Discount Received | numeric(10,0) | yes | Trade Discount Receivable Account |
| `p_tradediscountgrant_acct` | Trade Discount Granted | numeric(10,0) | yes | Trade Discount Granted Account |
| `p_cogs_acct` | Product COGS | numeric(10,0) | yes | Account for Cost of Goods Sold |
| `c_receivable_acct` | Customer Receivables | numeric(10,0) | yes | Account for Customer Receivables |
| `c_prepayment_acct` | Customer Prepayment | numeric(10,0) | yes | Account for customer prepayments |
| `v_liability_acct` | Vendor Liability | numeric(10,0) | yes | Account for Vendor Liability |
| `v_liability_services_acct` | Vendor Service Liability | numeric(10,0) |  | Account for Vendor Service Liability |
| `v_prepayment_acct` | Vendor Prepayment | numeric(10,0) | yes | Account for Vendor Prepayments |
| `paydiscount_exp_acct` | Payment Discount Expense | numeric(10,0) | yes | Payment Discount Expense Account |
| `writeoff_acct` | Write-off | numeric(10,0) | yes | Account for Receivables write-off |
| `paydiscount_rev_acct` | Payment Discount Revenue | numeric(10,0) | yes | Payment Discount Revenue Account |
| `unrealizedgain_acct` | Unrealized Gain Acct | numeric(10,0) | yes | Unrealized Gain Account for currency revaluation |
| `unrealizedloss_acct` | Unrealized Loss Acct | numeric(10,0) | yes | Unrealized Loss Account for currency revaluation |
| `realizedgain_acct` | Realized Gain Acct | numeric(10,0) | yes | Realized Gain Account |
| `realizedloss_acct` | Realized Loss Acct | numeric(10,0) | yes | Realized Loss Account |
| `withholding_acct` |  | numeric(10,0) |  |  |
| `e_prepayment_acct` |  | numeric(10,0) |  |  |
| `e_expense_acct` |  | numeric(10,0) |  |  |
| `pj_asset_acct` | Project Asset | numeric(10,0) | yes | Project Asset Account |
| `pj_wip_acct` | Work In Progress | numeric(10,0) | yes | Account for Work in Progress |
| `t_expense_acct` | Tax Expense | numeric(10,0) | yes | Account for paid tax you cannot reclaim |
| `t_liability_acct` |  | numeric(10,0) |  |  |
| `t_receivables_acct` |  | numeric(10,0) |  |  |
| `t_due_acct` | Tax Due | numeric(10,0) | yes | Account for Tax you have to pay |
| `t_credit_acct` | Tax Credit | numeric(10,0) | yes | Account for Tax you can reclaim |
| `b_intransit_acct` | Bank In Transit | numeric(10,0) | yes | Bank In Transit Account |
| `b_asset_acct` | Bank Asset | numeric(10,0) | yes | Bank Asset Account |
| `b_expense_acct` |  | numeric(10,0) |  |  |
| `b_interestrev_acct` | Bank Interest Revenue | numeric(10,0) | yes | Bank Interest Revenue Account |
| `b_interestexp_acct` | Bank Interest Expense | numeric(10,0) | yes | Bank Interest Expense Account |
| `b_unidentified_acct` |  | numeric(10,0) |  |  |
| `b_unallocatedcash_acct` | Unallocated Cash | numeric(10,0) | yes | Unallocated Cash Clearing Account |
| `b_paymentselect_acct` | Payment Selection | numeric(10,0) | yes | AP Payment Selection Clearing Account |
| `b_settlementgain_acct` |  | numeric(10,0) |  |  |
| `b_settlementloss_acct` |  | numeric(10,0) |  |  |
| `b_revaluationgain_acct` |  | numeric(10,0) |  |  |
| `b_revaluationloss_acct` |  | numeric(10,0) |  |  |
| `ch_expense_acct` | Charge Account | numeric(10,0) | yes | Charge Account |
| `ch_revenue_acct` |  | numeric(10,0) |  |  |
| `unearnedrevenue_acct` | Unearned Revenue | numeric(10,0) |  | Account for unearned revenue |
| `notinvoicedreceivables_acct` |  | numeric(10,0) |  |  |
| `notinvoicedrevenue_acct` |  | numeric(10,0) |  |  |
| `notinvoicedreceipts_acct` | Not-invoiced Receipts | numeric(10,0) | yes | Account for not-invoiced Material Receipts |
| `cb_asset_acct` | Cash Book Asset | numeric(10,0) |  | Cash Book Asset Account |
| `cb_cashtransfer_acct` | Cash Transfer | numeric(10,0) |  | Cash Transfer Clearing Account |
| `cb_differences_acct` | Cash Book Differences | numeric(10,0) |  | Cash Book Differences Account |
| `cb_expense_acct` | Cash Book Expense | numeric(10,0) |  | Cash Book Expense Account |
| `cb_receipt_acct` | Cash Book Receipt | numeric(10,0) |  | Cash Book Receipts Account |
| `processing` | Process Now | character(1) |  | Process Now |
| `c_receivable_services_acct` | Receivable Services | numeric(10,0) |  | Customer Accounts Receivables Services Account |
| `p_inventoryclearing_acct` | Inventory Clearing | numeric(10,0) | yes | Product Inventory Clearing Account |
| `p_costadjustment_acct` | Cost Adjustment | numeric(10,0) | yes | Product Cost Adjustment Account |
| `p_wip_acct` |  | numeric(10,0) |  |  |
| `p_methodchangevariance_acct` |  | numeric(10,0) |  |  |
| `p_usagevariance_acct` |  | numeric(10,0) |  |  |
| `p_ratevariance_acct` | Rate Variance | numeric(10,0) |  | The Rate Variance account is the account used Manufacturing Order |
| `p_mixvariance_acct` |  | numeric(10,0) |  |  |
| `p_floorstock_acct` |  | numeric(10,0) |  |  |
| `p_costofproduction_acct` |  | numeric(10,0) |  |  |
| `p_labor_acct` |  | numeric(10,0) |  |  |
| `p_burden_acct` |  | numeric(10,0) |  |  |
| `p_outsideprocessing_acct` |  | numeric(10,0) |  |  |
| `p_overhead_acct` |  | numeric(10,0) |  |  |
| `p_scrap_acct` |  | numeric(10,0) |  |  |
| `p_averagecostvariance_acct` | Average Cost Variance | numeric(10,0) |  | Average Cost Variance; default `NULL::numeric` |
| `c_acctschema_default_uu` | C_AcctSchema_Default_UU | character varying(36) |  | C_AcctSchema_Default_UU; default `NULL::character varying` |
| `p_landedcostclearing_acct` | Landed Cost Clearing | numeric(10,0) |  | Product Landed Cost Clearing Account; default `NULL::numeric` |

key is given for 2 of 84 rows only: `c_acctschema_id` (PK → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md)); `ch_revenue_acct` (→ [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md)).

values is given for 2 of 84 rows only: `isactive` (`Y` yes, `N` no); `processing` (`Y` yes, `N` no).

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

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.P_RateVariance_Acct.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_acctschema_default.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
