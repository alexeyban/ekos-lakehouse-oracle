---
title: "S_TIMEEXPENSELINE"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a0dcd5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# S_TIMEEXPENSELINE

Area [S](../../../source/data-model/s/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_S_TimeExpenseLine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `s_timeexpenseline_id` | numeric(10,0) | PK | yes | Expense Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `s_timeexpense_id` | numeric(10,0) |  | yes | Expense Report | [S_TIMEEXPENSE](../../../source/data-model/s/s_timeexpense.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `istimereport` | character(1) |  | yes | Time Report |  |  |  |
| `dateexpense` | timestamp without time zone |  |  | Expense Date |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `qty` | numeric |  |  | Quantity |  |  |  |
| `expenseamt` | numeric |  |  | Expense Amount |  |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `convertedamt` | numeric |  |  | Converted Amount |  |  |  |
| `s_resourceassignment_id` | numeric(10,0) |  |  | Resource Assignment |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `note` | character varying(255) |  |  | Note |  |  |  |
| `isinvoiced` | character(1) |  | yes | Invoiced |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_invoiceline_id` | numeric(10,0) |  |  | Invoice Line | [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  |
| `invoiceprice` | numeric |  |  | Invoice Price |  |  |  |
| `c_uom_id` | numeric(10,0) |  |  | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `c_orderline_id` | numeric(10,0) |  |  | Sales Order Line | [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  |
| `c_projectphase_id` | numeric(10,0) |  |  | Project Phase | [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  |
| `c_projecttask_id` | numeric(10,0) |  |  | Project Task | [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  |
| `s_timetype_id` | numeric(10,0) |  |  | Time Type | [S_TIMETYPE](../../../source/data-model/s/s_timetype.md) |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `qtyinvoiced` | numeric |  |  | Quantity Invoiced |  |  |  |
| `qtyreimbursed` | numeric |  |  | Quantity Reimbursed |  |  |  |
| `priceinvoiced` | numeric |  |  | Price Invoiced |  |  |  |
| `pricereimbursed` | numeric |  |  | Price Reimbursed |  |  |  |
| `s_timeexpenseline_uu` | character varying(36) |  |  | S_TimeExpenseLine_UU |  |  |  |
| `linenetamt` | numeric |  |  | Line Amount |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `s_timeexpenseline.s_timeexpenseline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_timeexpenseline.s_timeexpenseline_isinvoiced_check` | `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_timeexpenseline.s_timeexpenseline_istimereport_check` | `istimereport = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | s_timeexpenseline.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | s_timeexpenseline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | s_timeexpenseline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | s_timeexpenseline.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | s_timeexpenseline.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | s_timeexpenseline.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | s_timeexpenseline.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | s_timeexpenseline.c_projectphase_id → c_projectphase.c_projectphase_id | NO ACTION |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | s_timeexpenseline.c_projecttask_id → c_projecttask.c_projecttask_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | s_timeexpenseline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | s_timeexpenseline.m_product_id → m_product.m_product_id | NO ACTION |
| [S_RESOURCEASSIGNMENT](../../../source/data-model/s/s_resourceassignment.md) | s_timeexpenseline.s_resourceassignment_id → s_resourceassignment.s_resourceassignment_id | NO ACTION |
| [S_TIMEEXPENSE](../../../source/data-model/s/s_timeexpense.md) | s_timeexpenseline.s_timeexpense_id → s_timeexpense.s_timeexpense_id | CASCADE |
| [S_TIMETYPE](../../../source/data-model/s/s_timetype.md) | s_timeexpenseline.s_timetype_id → s_timetype.s_timetype_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | c_projectissue.s_timeexpenseline_id → s_timeexpenseline.s_timeexpenseline_id | NO ACTION |

```mermaid
erDiagram
  C_ACTIVITY ||--o{ S_TIMEEXPENSELINE : ""
  C_BPARTNER ||--o{ S_TIMEEXPENSELINE : ""
  C_CAMPAIGN ||--o{ S_TIMEEXPENSELINE : ""
  C_CURRENCY ||--o{ S_TIMEEXPENSELINE : ""
  C_INVOICELINE ||--o{ S_TIMEEXPENSELINE : ""
  C_ORDERLINE ||--o{ S_TIMEEXPENSELINE : ""
  C_PROJECT ||--o{ S_TIMEEXPENSELINE : ""
  C_PROJECTPHASE ||--o{ S_TIMEEXPENSELINE : ""
  C_PROJECTTASK ||--o{ S_TIMEEXPENSELINE : ""
  C_UOM ||--o{ S_TIMEEXPENSELINE : ""
  M_PRODUCT ||--o{ S_TIMEEXPENSELINE : ""
  S_RESOURCEASSIGNMENT ||--o{ S_TIMEEXPENSELINE : ""
  S_TIMEEXPENSE ||--o{ S_TIMEEXPENSELINE : ""
  S_TIMEEXPENSELINE ||--o{ C_PROJECTISSUE : ""
  S_TIMETYPE ||--o{ S_TIMEEXPENSELINE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

45 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-12-04T16:13 | iD10 | `drop_column` | PriceEntered | IDEMPIERE-5602 |
| 2023-12-04T16:13 | iD10 | `add_column` | LineNetAmt | IDEMPIERE-5602 |
| 2023-12-04T16:13 | iD10 | `drop_column` | PriceEntered | IDEMPIERE-5602 |
| 2023-12-04T16:13 | iD10 | `add_column` | LineNetAmt | IDEMPIERE-5602 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-07T15:43 | iD10 | `add_column` | PriceEntered | IDEMPIERE-5602 |
| 2023-03-07T15:43 | iD10 | `add_column` | PriceEntered | IDEMPIERE-5602 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.DateExpense.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.s_timeexpenseline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
