---
title: "S_RESOURCE"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ce0c9c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# S_RESOURCE

Area [S](../../../source/data-model/s/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_S_Resource`, access level 3 - Client - Org.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `s_resource_id` | Resource | numeric(10,0) | PK | yes |  | Resource |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `s_resourcetype_id` | Resource Type | numeric(10,0) | → [S_RESOURCETYPE](../../../source/data-model/s/s_resourcetype.md) | yes |  | Resource Type |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  | Storage Warehouse and Service Point |
| `isavailable` | Available | character(1) |  | yes | `Y` yes, `N` no | Resource is available; default `'Y'::bpchar` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `chargeableqty` | Chargeable Quantity | numeric |  |  |  | Chargeable Quantity; default `0` |
| `percentutilization` | % Utilization | numeric |  | yes |  | % Utilization; default `(100)::numeric` |
| `dailycapacity` | Daily Capacity | numeric |  |  |  | Daily Capacity |
| `ismanufacturingresource` | Manufacturing Resource | character(1) |  |  | `Y` yes, `N` no | Manufacturing Resource; default `'N'::bpchar` |
| `waitingtime` | Waiting Time | numeric |  |  |  | Workflow Simulation Waiting time |
| `manufacturingresourcetype` | Manufacturing Resource Type | character(2) |  |  | `PL` Production Line, `PT` Plant, `WC` Work Center, [1 more](#codes) | Manufacturing Resource Type |
| `queuingtime` | Queuing Time | numeric |  |  |  | Queue time is the time a job waits at a work center before begin handled. |
| `planninghorizon` | Planning Horizon | numeric(10,0) |  |  |  | The planning horizon is the amount of time (Days) an organisation will look into the future when preparing a strategic plan.; default `(0)::numeric` |
| `s_resource_uu` | S_Resource_UU | character varying(36) |  |  |  | S_Resource_UU; default `NULL::character varying` |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `MANUFACTURINGRESOURCETYPE` | `PL` | Production Line |
| `MANUFACTURINGRESOURCETYPE` | `PT` | Plant |
| `MANUFACTURINGRESOURCETYPE` | `WC` | Work Center |
| `MANUFACTURINGRESOURCETYPE` | `WS` | Work Station |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.s_resource.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
