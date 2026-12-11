---
title: "S_RESOURCE"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.56b9dd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# S_RESOURCE

Area [S](../../../source/data-model/s/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_S_Resource`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `s_resource_id` | numeric(10,0) | PK | yes | Resource |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `s_resourcetype_id` | numeric(10,0) |  | yes | Resource Type | [S_RESOURCETYPE](../../../source/data-model/s/s_resourcetype.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  | yes | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `isavailable` | character(1) |  | yes | Available |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `chargeableqty` | numeric |  |  | Chargeable Quantity |  |  |  |
| `percentutilization` | numeric |  | yes | % Utilization |  |  |  |
| `dailycapacity` | numeric |  |  | Daily Capacity |  |  |  |
| `ismanufacturingresource` | character(1) |  |  | Manufacturing Resource |  |  |  |
| `waitingtime` | numeric |  |  | Waiting Time |  |  |  |
| `manufacturingresourcetype` | character(2) |  |  | Manufacturing Resource Type |  |  |  |
| `queuingtime` | numeric |  |  | Queuing Time |  |  |  |
| `planninghorizon` | numeric(10,0) |  |  | Planning Horizon |  |  |  |
| `s_resource_uu` | character varying(36) |  |  | S_Resource_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `s_resource.chk_col_53272` | `percentutilization >= 0::numeric` |
| `s_resource.s_resource_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resource.s_resource_isavailable_check` | `isavailable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resource.s_resource_ismanufacturingresource_check` | `ismanufacturingresource = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | s_resource.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | s_resource.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [S_RESOURCETYPE](../../../source/data-model/s/s_resourcetype.md) | s_resource.s_resourcetype_id → s_resourcetype.s_resourcetype_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.s_resource_id → s_resource.s_resource_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_workflow.s_resource_id → s_resource.s_resource_id | NO ACTION |
| `I_PRODUCTPLANNING` | i_productplanning.s_resource_id → s_resource.s_resource_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.s_resource_id → s_resource.s_resource_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.s_resource_id → s_resource.s_resource_id | NO ACTION |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.s_resource_id → s_resource.s_resource_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.s_resource_id → s_resource.s_resource_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.s_resource_id → s_resource.s_resource_id | NO ACTION |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_workflow.s_resource_id → s_resource.s_resource_id | NO ACTION |
| [PP_PRODUCT_PLANNING](../../../source/data-model/pp/pp_product_planning.md) | pp_product_planning.s_resource_id → s_resource.s_resource_id | NO ACTION |
| [S_RESOURCEASSIGNMENT](../../../source/data-model/s/s_resourceassignment.md) | s_resourceassignment.s_resource_id → s_resource.s_resource_id | NO ACTION |
| [S_RESOURCEUNAVAILABLE](../../../source/data-model/s/s_resourceunavailable.md) | s_resourceunavailable.s_resource_id → s_resource.s_resource_id | CASCADE |

```mermaid
erDiagram
  AD_USER ||--o{ S_RESOURCE : ""
  M_WAREHOUSE ||--o{ S_RESOURCE : ""
  S_RESOURCE ||--o{ AD_WF_NODE : ""
  S_RESOURCE ||--o{ AD_WORKFLOW : ""
  S_RESOURCE ||--o{ I_PRODUCTPLANNING : ""
  S_RESOURCE ||--o{ M_PRODUCT : ""
  S_RESOURCE ||--o{ PP_COST_COLLECTOR : ""
  S_RESOURCE ||--o{ PP_MRP : ""
  S_RESOURCE ||--o{ PP_ORDER : ""
  S_RESOURCE ||--o{ PP_ORDER_NODE : ""
  S_RESOURCE ||--o{ PP_ORDER_WORKFLOW : ""
  S_RESOURCE ||--o{ PP_PRODUCT_PLANNING : ""
  S_RESOURCE ||--o{ S_RESOURCEASSIGNMENT : ""
  S_RESOURCE ||--o{ S_RESOURCEUNAVAILABLE : ""
  S_RESOURCETYPE ||--o{ S_RESOURCE : ""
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
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

24 change(s); the latest:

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
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.s_resource.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
