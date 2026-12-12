---
title: "M_PRODUCT_CATEGORY_ACCT"
order: 81
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9d1224
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PRODUCT_CATEGORY_ACCT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Product_Category_Acct`, access level 3 - Client - Org.

## Columns

37 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `m_product_category_id` | Product Category | numeric(10,0) | yes |  | Category of a Product |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | yes |  | Rules for accounting |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `p_revenue_acct` | Product Revenue | numeric(10,0) | yes |  | Account for Product Revenue (Sales Account) |
| `p_expense_acct` | Product Expense | numeric(10,0) | yes |  | Account for Product Expense |
| `p_asset_acct` | Product Asset | numeric(10,0) | yes |  | Account for Product Asset (Inventory) |
| `p_cogs_acct` | Product COGS | numeric(10,0) | yes |  | Account for Cost of Goods Sold |
| `p_purchasepricevariance_acct` | Purchase Price Variance | numeric(10,0) | yes |  | Difference between Standard Cost and Purchase Price (PPV) |
| `p_invoicepricevariance_acct` | Invoice Price Variance | numeric(10,0) | yes |  | Difference between Costs and Invoice Price (IPV) |
| `p_tradediscountrec_acct` | Trade Discount Received | numeric(10,0) | yes |  | Trade Discount Receivable Account |
| `p_tradediscountgrant_acct` | Trade Discount Granted | numeric(10,0) | yes |  | Trade Discount Granted Account |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now |
| `costingmethod` | Costing Method | character(1) |  | `A` Average PO, `F` Fifo, `I` Average Invoice, [6 more](#codes) | Indicates how Costs will be calculated |
| `costinglevel` | Costing Level | character(1) |  | `B` Batch/Lot, `C` Client, `O` Organization | The lowest level to accumulate Costing Information |
| `p_inventoryclearing_acct` | Inventory Clearing | numeric(10,0) |  |  | Product Inventory Clearing Account |
| `p_costadjustment_acct` | Cost Adjustment | numeric(10,0) |  |  | Product Cost Adjustment Account |
| `p_floorstock_acct` |  | numeric(10,0) |  |  |  |
| `p_wip_acct` |  | numeric(10,0) |  |  |  |
| `p_methodchangevariance_acct` |  | numeric(10,0) |  |  |  |
| `p_usagevariance_acct` |  | numeric(10,0) |  |  |  |
| `p_ratevariance_acct` | Rate Variance | numeric(10,0) |  |  | The Rate Variance account is the account used Manufacturing Order |
| `p_mixvariance_acct` |  | numeric(10,0) |  |  |  |
| `p_costofproduction_acct` |  | numeric(10,0) |  |  |  |
| `p_labor_acct` |  | numeric(10,0) |  |  |  |
| `p_burden_acct` |  | numeric(10,0) |  |  |  |
| `p_outsideprocessing_acct` |  | numeric(10,0) |  |  |  |
| `p_overhead_acct` |  | numeric(10,0) |  |  |  |
| `p_scrap_acct` |  | numeric(10,0) |  |  |  |
| `p_averagecostvariance_acct` | Average Cost Variance | numeric(10,0) |  |  | Average Cost Variance; default `NULL::numeric` |
| `m_product_category_acct_uu` | M_Product_Category_Acct_UU | character varying(36) |  |  | M_Product_Category_Acct_UU; default `NULL::character varying` |
| `p_landedcostclearing_acct` | Landed Cost Clearing | numeric(10,0) |  |  | Product Landed Cost Clearing Account; default `NULL::numeric` |

key is given for 3 of 37 rows only: `m_product_category_id` (PK → [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md)); `c_acctschema_id` (PK → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md)); `p_averagecostvariance_acct` (→ [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md)).

## Check constraints

| name | expression |
|---|---|
| `m_product_category_acct.m_product_category_acct_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | m_product_category_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | m_product_category_acct.p_averagecostvariance_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | m_product_category_acct.m_product_category_id → m_product_category.m_product_category_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ M_PRODUCT_CATEGORY_ACCT : ""
  C_VALIDCOMBINATION ||--o{ M_PRODUCT_CATEGORY_ACCT : ""
  M_PRODUCT_CATEGORY ||--o{ M_PRODUCT_CATEGORY_ACCT : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `COSTINGLEVEL` | `B` | Batch/Lot |
| `COSTINGLEVEL` | `C` | Client |
| `COSTINGLEVEL` | `O` | Organization |
| `COSTINGMETHOD` | `A` | Average PO |
| `COSTINGMETHOD` | `F` | Fifo |
| `COSTINGMETHOD` | `I` | Average Invoice |
| `COSTINGMETHOD` | `L` | Lifo |
| `COSTINGMETHOD` | `S` | Standard Costing |
| `COSTINGMETHOD` | `U` | User Defined |
| `COSTINGMETHOD` | `i` | Last Invoice |
| `COSTINGMETHOD` | `p` | Last PO Price |
| `COSTINGMETHOD` | `x` | _ |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, insert, update |  |  |
| component | `org.adempiere.base` | read |  |  |

## Schema history

59 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.P_CostAdjustment_Acct.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.P_InventoryClearing_Acct.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.P_RateVariance_Acct.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_product_category_acct.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
