---
title: "S_TIMEEXPENSELINE"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.853299
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# S_TIMEEXPENSELINE

Area [S](../../../source/data-model/s/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_S_TimeExpenseLine`, access level 1 - Org.

## Columns

39 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `s_timeexpenseline_id` | Expense Line | numeric(10,0) | PK | yes |  | Time and Expense Report Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `s_timeexpense_id` | Expense Report | numeric(10,0) | → [S_TIMEEXPENSE](../../../source/data-model/s/s_timeexpense.md) | yes |  | Time and Expense Report |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document |
| `istimereport` | Time Report | character(1) |  | yes | `Y` yes, `N` no | Line is a time report only (no expense); default `'N'::bpchar` |
| `dateexpense` | Expense Date | timestamp without time zone |  |  |  | Date of expense |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `qty` | Quantity | numeric |  |  |  | Quantity; default `0` |
| `expenseamt` | Expense Amount | numeric |  |  |  | Amount for this expense; default `0` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record |
| `convertedamt` | Converted Amount | numeric |  |  |  | Converted Amount; default `0` |
| `s_resourceassignment_id` | Resource Assignment | numeric(10,0) | → [S_RESOURCEASSIGNMENT](../../../source/data-model/s/s_resourceassignment.md) |  |  | Resource Assignment |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `note` | Note | character varying(255) |  |  |  | Optional additional user defined information |
| `isinvoiced` | Invoiced | character(1) |  | yes | `Y` yes, `N` no | Is this invoiced?; default `'N'::bpchar` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_invoiceline_id` | Invoice Line | numeric(10,0) | → [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  | Invoice Detail Line |
| `invoiceprice` | Invoice Price | numeric |  |  |  | Unit price to be invoiced or 0 for default price; default `0` |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  |  | Unit of Measure |
| `c_orderline_id` | Sales Order Line | numeric(10,0) | → [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  | Sales Order Line |
| `c_projectphase_id` | Project Phase | numeric(10,0) | → [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  | Phase of a Project |
| `c_projecttask_id` | Project Task | numeric(10,0) | → [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  | Actual Project Task in a Phase |
| `s_timetype_id` | Time Type | numeric(10,0) | → [S_TIMETYPE](../../../source/data-model/s/s_timetype.md) |  |  | Type of time recorded |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `qtyinvoiced` | Quantity Invoiced | numeric |  |  |  | Invoiced Quantity |
| `qtyreimbursed` | Quantity Reimbursed | numeric |  |  |  | The reimbursed quantity |
| `priceinvoiced` | Price Invoiced | numeric |  |  |  | The priced invoiced to the customer (in the currency of the customer&#039;s AR price list) - 0 for default price |
| `pricereimbursed` | Price Reimbursed | numeric |  |  |  | The reimbursed price (in currency of the employee&#039;s AP price list) |
| `s_timeexpenseline_uu` | S_TimeExpenseLine_UU | character varying(36) |  |  |  | S_TimeExpenseLine_UU; default `NULL::character varying` |
| `linenetamt` | Line Amount | numeric |  |  |  | Line Extended Amount (Quantity * Actual Price) without Freight and Charges |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.s_timeexpenseline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
