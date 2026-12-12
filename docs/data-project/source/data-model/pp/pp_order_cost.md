---
title: "PP_ORDER_COST"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.3b4a66
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_ORDER_COST

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_Cost`, access level 3 - Client - Org.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `ad_workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  | Workflow or combination of tasks |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes | Rules for accounting |
| `costingmethod` | Costing Method | character(1) |  |  | Indicates how Costs will be calculated; default `'x'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `cumulatedamt` | Accumulated Amt | numeric |  |  | Total Amount |
| `cumulatedamtpost` | Cumulated Amt Post | numeric |  |  | Cumulated Amt Post |
| `cumulatedqty` | Accumulated Qty | numeric |  |  | Total Quantity |
| `cumulatedqtypost` | Cumulated Qty Post | numeric |  |  | Cumulated Qty Post |
| `currentcostprice` | Current Cost Price | numeric |  |  | The currently used cost price |
| `currentcostpricell` | Current Cost Price Lower Level | numeric |  |  | Current Price Lower Level Is the sum of the costs of the components of this product manufactured for this level. |
| `currentqty` | Current Quantity | numeric |  |  | Current Quantity |
| `isactive` | Active | character(1) |  | yes | The record is active in the system |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  | Product Attribute Set Instance |
| `m_costelement_id` | Cost Element | numeric(10,0) | → [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) |  | Product Cost Element |
| `m_costtype_id` | Cost Type | numeric(10,0) | → [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) | yes | Type of Cost (e.g. Current, Plan, Future) |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `pp_order_cost_id` | Manufacturing Order Cost | numeric(10,0) | PK | yes | Manufacturing Order Cost |
| `pp_order_id` | Manufacturing Order | numeric(10,0) | → [PP_ORDER](../../../source/data-model/pp/pp_order.md) | yes | Manufacturing Order |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `pp_order_cost_uu` | PP_Order_Cost_UU | character varying(36) |  |  | PP_Order_Cost_UU; default `NULL::character varying` |

values is given for 2 of 24 rows only: `costingmethod` (`A` Average PO, `F` Fifo, `I` Average Invoice, [6 more](#codes)); `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `pp_order_cost.pp_order_cost_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 7 rows).

| table | columns |
|---|---|
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | pp_order_cost.ad_workflow_id → ad_workflow.ad_workflow_id |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | pp_order_cost.c_acctschema_id → c_acctschema.c_acctschema_id |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | pp_order_cost.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id |
| [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | pp_order_cost.m_costelement_id → m_costelement.m_costelement_id |
| [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) | pp_order_cost.m_costtype_id → m_costtype.m_costtype_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_order_cost.m_product_id → m_product.m_product_id |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order_cost.pp_order_id → pp_order.pp_order_id |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_WORKFLOW ||--o{ PP_ORDER_COST : ""
  C_ACCTSCHEMA ||--o{ PP_ORDER_COST : ""
  M_ATTRIBUTESETINSTANCE ||--o{ PP_ORDER_COST : ""
  M_COSTELEMENT ||--o{ PP_ORDER_COST : ""
  M_COSTTYPE ||--o{ PP_ORDER_COST : ""
  M_PRODUCT ||--o{ PP_ORDER_COST : ""
  PP_ORDER ||--o{ PP_ORDER_COST : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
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

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

27 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_order_cost.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
