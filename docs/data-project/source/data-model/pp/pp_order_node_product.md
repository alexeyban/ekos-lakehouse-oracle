---
title: "PP_ORDER_NODE_PRODUCT"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f68704
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_ORDER_NODE_PRODUCT

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_Node_Product`, access level 3 - Client - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `pp_order_id` | Manufacturing Order | numeric(10,0) | → [PP_ORDER](../../../source/data-model/pp/pp_order.md) | yes |  | Manufacturing Order |
| `pp_order_node_id` | Manufacturing Order Activity | numeric(10,0) | → [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | yes |  | Workflow Node (activity), step or process |
| `pp_order_node_product_id` | Manufacturing Order Activity Product | numeric(10,0) | PK | yes |  | Manufacturing Order Activity Product |
| `pp_order_workflow_id` | Manufacturing Order Workflow | numeric(10,0) | → [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | yes |  | Manufacturing Order Workflow |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `yield` |  | numeric(10,0) |  |  |  |  |
| `issubcontracting` | Is Subcontracting | character(1) |  |  | `Y` yes, `N` no | Is Subcontracting |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first |
| `qty` | Quantity | numeric |  |  |  | Quantity |
| `pp_order_node_product_uu` | PP_Order_Node_Product_UU | character varying(36) |  |  |  | PP_Order_Node_Product_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pp_order_node_product.pp_order_node_product_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_node_product.pp_order_node_product_issubcontracting_check` | `issubcontracting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_order_node_product.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order_node_product.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node_product.pp_order_node_id → pp_order_node.pp_order_node_id | NO ACTION |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_node_product.pp_order_workflow_id → pp_order_workflow.pp_order_workflow_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  M_PRODUCT ||--o{ PP_ORDER_NODE_PRODUCT : ""
  PP_ORDER ||--o{ PP_ORDER_NODE_PRODUCT : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_NODE_PRODUCT : ""
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_NODE_PRODUCT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

21 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PP_ORDER_NODE_PRODUCT_UU | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_order_node_product.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
