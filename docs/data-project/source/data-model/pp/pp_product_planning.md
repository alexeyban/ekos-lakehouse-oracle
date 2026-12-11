---
title: "PP_PRODUCT_PLANNING"
order: 22
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.21a998
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PP_PRODUCT_PLANNING

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Product_Planning`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_workflow_id` | numeric(10,0) |  |  | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `deliverytime_promised` | numeric |  |  | Promised Delivery Time |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `iscreateplan` | character(1) |  | yes | Create Plan |  |  |  |
| `isissue` | character(1) |  | yes |  |  |  |  |
| `ismps` | character(1) |  |  | Is MPS |  |  |  |
| `isphantom` | character(1) |  | yes | Phantom |  |  |  |
| `isrequiredmrp` | character(1) |  | yes | Required Calculate MRP |  |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  |  | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `order_max` | numeric |  |  | Maximum Order Qty |  |  |  |
| `order_min` | numeric |  |  | Minimum Order Qty |  |  |  |
| `order_pack` | numeric |  |  | Order Pack Qty |  |  |  |
| `order_period` | numeric |  |  | Order Period |  |  |  |
| `order_policy` | character varying(3) |  |  | Order Policy |  |  |  |
| `order_qty` | numeric |  |  | Order Qty |  |  |  |
| `pp_product_bom_id` | numeric(10,0) |  |  | BOM &amp; Formula | [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) |  |  |
| `pp_product_planning_id` | numeric(10,0) | PK | yes | Product Planning |  |  |  |
| `planner_id` | numeric(10,0) |  |  | Planner | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `s_resource_id` | numeric(10,0) |  |  | Resource | [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  |
| `timefence` | numeric |  |  | Time Fence |  |  |  |
| `transferttime` | numeric |  |  | Transfer Time |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `workingtime` | numeric |  |  | Working Time |  |  |  |
| `yield` | numeric(10,0) |  |  | Yield % |  |  |  |
| `dd_networkdistribution_id` | numeric(10,0) |  |  | Network Distribution | [DD_NETWORKDISTRIBUTION](../../../source/data-model/dd/dd_networkdistribution.md) |  |  |
| `safetystock` | numeric |  |  | Safety Stock Qty |  |  |  |
| `isrequireddrp` | character(1) |  | yes | Required Calculate DRP |  |  |  |
| `pp_product_planning_uu` | character varying(36) |  |  | PP_Product_Planning_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pp_product_planning.pp_product_planning_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_product_planning.pp_product_planning_iscreateplan_check` | `iscreateplan = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_product_planning.pp_product_planning_isissue_check` | `isissue = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_product_planning.pp_product_planning_ismps_check` | `ismps = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_product_planning.pp_product_planning_isphantom_check` | `isphantom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_product_planning.pp_product_planning_isrequireddrp_check` | `isrequireddrp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_product_planning.pp_product_planning_isrequiredmrp_check` | `isrequiredmrp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pp_product_planning.planner_id → ad_user.ad_user_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | pp_product_planning.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [DD_NETWORKDISTRIBUTION](../../../source/data-model/dd/dd_networkdistribution.md) | pp_product_planning.dd_networkdistribution_id → dd_networkdistribution.dd_networkdistribution_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_product_planning.m_product_id → m_product.m_product_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | pp_product_planning.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | pp_product_planning.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | pp_product_planning.s_resource_id → s_resource.s_resource_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_PRODUCTPLANNING` | i_productplanning.pp_product_planning_id → pp_product_planning.pp_product_planning_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ PP_PRODUCT_PLANNING : ""
  AD_WORKFLOW ||--o{ PP_PRODUCT_PLANNING : ""
  DD_NETWORKDISTRIBUTION ||--o{ PP_PRODUCT_PLANNING : ""
  M_PRODUCT ||--o{ PP_PRODUCT_PLANNING : ""
  M_WAREHOUSE ||--o{ PP_PRODUCT_PLANNING : ""
  PP_PRODUCT_BOM ||--o{ PP_PRODUCT_PLANNING : ""
  PP_PRODUCT_PLANNING ||--o{ I_PRODUCTPLANNING : ""
  S_RESOURCE ||--o{ PP_PRODUCT_PLANNING : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| routine | `rv_pp_mrp` | read |  |  |

## Schema history

30 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.pp_product_planning.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
