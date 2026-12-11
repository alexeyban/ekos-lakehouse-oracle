---
title: "M_PRODUCT_CATEGORY_ACCT"
order: 81
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.01e89b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_PRODUCT_CATEGORY_ACCT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Product_Category_Acct`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_product_category_id` | numeric(10,0) | PK | yes | Product Category | [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  |
| `c_acctschema_id` | numeric(10,0) | PK | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `p_revenue_acct` | numeric(10,0) |  | yes | Product Revenue |  |  |  |
| `p_expense_acct` | numeric(10,0) |  | yes | Product Expense |  |  |  |
| `p_asset_acct` | numeric(10,0) |  | yes | Product Asset |  |  |  |
| `p_cogs_acct` | numeric(10,0) |  | yes | Product COGS |  |  |  |
| `p_purchasepricevariance_acct` | numeric(10,0) |  | yes | Purchase Price Variance |  |  |  |
| `p_invoicepricevariance_acct` | numeric(10,0) |  | yes | Invoice Price Variance |  |  |  |
| `p_tradediscountrec_acct` | numeric(10,0) |  | yes | Trade Discount Received |  |  |  |
| `p_tradediscountgrant_acct` | numeric(10,0) |  | yes | Trade Discount Granted |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `costingmethod` | character(1) |  |  | Costing Method |  |  |  |
| `costinglevel` | character(1) |  |  | Costing Level |  |  |  |
| `p_inventoryclearing_acct` | numeric(10,0) |  |  | Inventory Clearing |  |  |  |
| `p_costadjustment_acct` | numeric(10,0) |  |  | Cost Adjustment |  |  |  |
| `p_floorstock_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_wip_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_methodchangevariance_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_usagevariance_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_ratevariance_acct` | numeric(10,0) |  |  | Rate Variance |  |  |  |
| `p_mixvariance_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_costofproduction_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_labor_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_burden_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_outsideprocessing_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_overhead_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_scrap_acct` | numeric(10,0) |  |  |  |  |  |  |
| `p_averagecostvariance_acct` | numeric(10,0) |  |  | Average Cost Variance |  |  |  |
| `m_product_category_acct_uu` | character varying(36) |  |  | M_Product_Category_Acct_UU |  |  |  |
| `p_landedcostclearing_acct` | numeric(10,0) |  |  | Landed Cost Clearing |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.P_CostAdjustment_Acct.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.P_InventoryClearing_Acct.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.P_RateVariance_Acct.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.m_product_category_acct.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
