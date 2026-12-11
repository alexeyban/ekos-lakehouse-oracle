---
title: "PP_ORDER_COST"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a0e3b1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PP_ORDER_COST

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_Cost`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_workflow_id` | numeric(10,0) |  |  | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `costingmethod` | character(1) |  |  | Costing Method |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `cumulatedamt` | numeric |  |  | Accumulated Amt |  |  |  |
| `cumulatedamtpost` | numeric |  |  | Cumulated Amt Post |  |  |  |
| `cumulatedqty` | numeric |  |  | Accumulated Qty |  |  |  |
| `cumulatedqtypost` | numeric |  |  | Cumulated Qty Post |  |  |  |
| `currentcostprice` | numeric |  |  | Current Cost Price |  |  |  |
| `currentcostpricell` | numeric |  |  | Current Cost Price Lower Level |  |  |  |
| `currentqty` | numeric |  |  | Current Quantity |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `m_costelement_id` | numeric(10,0) |  |  | Cost Element | [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) |  |  |
| `m_costtype_id` | numeric(10,0) |  | yes | Cost Type | [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `pp_order_cost_id` | numeric(10,0) | PK | yes | Manufacturing Order Cost |  |  |  |
| `pp_order_id` | numeric(10,0) |  | yes | Manufacturing Order | [PP_ORDER](../../../source/data-model/pp/pp_order.md) |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `pp_order_cost_uu` | character varying(36) |  |  | PP_Order_Cost_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pp_order_cost.pp_order_cost_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | pp_order_cost.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | pp_order_cost.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | pp_order_cost.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | pp_order_cost.m_costelement_id → m_costelement.m_costelement_id | NO ACTION |
| [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) | pp_order_cost.m_costtype_id → m_costtype.m_costtype_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_order_cost.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order_cost.pp_order_id → pp_order.pp_order_id | NO ACTION |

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

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

27 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.pp_order_cost.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
