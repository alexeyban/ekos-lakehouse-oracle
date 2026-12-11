---
title: "PP_ORDER_NODE_PRODUCT"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.51aae6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PP_ORDER_NODE_PRODUCT

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_Node_Product`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `pp_order_id` | numeric(10,0) |  | yes | Manufacturing Order | [PP_ORDER](../../../source/data-model/pp/pp_order.md) |  |  |
| `pp_order_node_id` | numeric(10,0) |  | yes | Manufacturing Order Activity | [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) |  |  |
| `pp_order_node_product_id` | numeric(10,0) | PK | yes | Manufacturing Order Activity Product |  |  |  |
| `pp_order_workflow_id` | numeric(10,0) |  | yes | Manufacturing Order Workflow | [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `yield` | numeric(10,0) |  |  |  |  |  |  |
| `issubcontracting` | character(1) |  |  | Is Subcontracting |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `qty` | numeric |  |  | Quantity |  |  |  |
| `pp_order_node_product_uu` | character varying(36) |  |  | PP_Order_Node_Product_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.pp_order_node_product.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
