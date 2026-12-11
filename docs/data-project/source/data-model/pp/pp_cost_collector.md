---
title: "PP_COST_COLLECTOR"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a078ec
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PP_COST_COLLECTOR

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Cost_Collector`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_doctypetarget_id` | numeric(10,0) |  | yes | Target Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_uom_id` | numeric(10,0) |  |  | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `docaction` | character(2) |  |  | Document Action |  |  |  |
| `docstatus` | character(2) |  |  | Document Status |  |  |  |
| `durationreal` | numeric |  |  | Duration Real |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isbatchtime` | character(1) |  |  | Is Batch Time |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `m_locator_id` | numeric(10,0) |  | yes | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  | yes | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `movementdate` | timestamp without time zone |  | yes | Movement Date |  |  |  |
| `movementqty` | numeric |  | yes | Movement Quantity |  |  |  |
| `pp_cost_collector_id` | numeric(10,0) | PK | yes | Manufacturing Cost Collector |  |  |  |
| `pp_order_bomline_id` | numeric(10,0) |  |  | Manufacturing Order BOM Line | [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) |  |  |
| `pp_order_id` | numeric(10,0) |  | yes | Manufacturing Order | [PP_ORDER](../../../source/data-model/pp/pp_order.md) |  |  |
| `pp_order_node_id` | numeric(10,0) |  |  | Manufacturing Order Activity | [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) |  |  |
| `pp_order_workflow_id` | numeric(10,0) |  |  | Manufacturing Order Workflow | [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `qtyreject` | numeric |  |  | Qty Reject |  |  |  |
| `s_resource_id` | numeric(10,0) |  | yes | Resource | [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  |
| `scrappedqty` | numeric |  |  | Scrapped Quantity |  |  |  |
| `setuptimereal` | numeric |  |  | Setup Time Real |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `reversal_id` | numeric(10,0) |  |  | Reversal ID | [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) |  |  |
| `costcollectortype` | character varying(3) |  | yes | Cost Collector Type |  |  |  |
| `issubcontracting` | character(1) |  |  | Is Subcontracting |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `pp_cost_collector_uu` | character varying(36) |  |  | PP_Cost_Collector_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pp_cost_collector.pp_cost_collector_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_cost_collector.pp_cost_collector_isbatchtime_check` | `isbatchtime = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_cost_collector.pp_cost_collector_issubcontracting_check` | `issubcontracting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_cost_collector.pp_cost_collector_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | pp_cost_collector.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pp_cost_collector.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | pp_cost_collector.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | pp_cost_collector.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | pp_cost_collector.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | pp_cost_collector.c_project_id → c_project.c_project_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | pp_cost_collector.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | pp_cost_collector.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | pp_cost_collector.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_cost_collector.m_product_id → m_product.m_product_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | pp_cost_collector.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.reversal_id → pp_cost_collector.pp_cost_collector_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_cost_collector.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_cost_collector.pp_order_bomline_id → pp_order_bomline.pp_order_bomline_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_cost_collector.pp_order_node_id → pp_order_node.pp_order_node_id | NO ACTION |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_cost_collector.pp_order_workflow_id → pp_order_workflow.pp_order_workflow_id | NO ACTION |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | pp_cost_collector.s_resource_id → s_resource.s_resource_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id | NO ACTION |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id | NO ACTION |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id | NO ACTION |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transaction.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.reversal_id → pp_cost_collector.pp_cost_collector_id | NO ACTION |
| [PP_COST_COLLECTORMA](../../../source/data-model/pp/pp_cost_collectorma.md) | pp_cost_collectorma.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ PP_COST_COLLECTOR : ""
  AD_USER ||--o{ PP_COST_COLLECTOR : ""
  C_ACTIVITY ||--o{ PP_COST_COLLECTOR : ""
  C_CAMPAIGN ||--o{ PP_COST_COLLECTOR : ""
  C_DOCTYPE ||--o{ PP_COST_COLLECTOR : ""
  C_PROJECT ||--o{ PP_COST_COLLECTOR : ""
  C_UOM ||--o{ PP_COST_COLLECTOR : ""
  M_ATTRIBUTESETINSTANCE ||--o{ PP_COST_COLLECTOR : ""
  M_LOCATOR ||--o{ PP_COST_COLLECTOR : ""
  M_PRODUCT ||--o{ PP_COST_COLLECTOR : ""
  M_WAREHOUSE ||--o{ PP_COST_COLLECTOR : ""
  PP_COST_COLLECTOR ||--o{ C_ORDERLINE : ""
  PP_COST_COLLECTOR ||--o{ HR_MOVEMENT : ""
  PP_COST_COLLECTOR ||--o{ M_COSTDETAIL : ""
  PP_COST_COLLECTOR ||--o{ M_TRANSACTION : ""
  PP_COST_COLLECTOR ||--o{ PP_COST_COLLECTOR : ""
  PP_COST_COLLECTOR ||--o{ PP_COST_COLLECTORMA : ""
  PP_ORDER ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_BOMLINE ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_NODE ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_WORKFLOW ||--o{ PP_COST_COLLECTOR : ""
  S_RESOURCE ||--o{ PP_COST_COLLECTOR : ""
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
| routine | `rv_pp_order_transactions` | read |  |  |

## Schema history

68 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.pp_cost_collector.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
