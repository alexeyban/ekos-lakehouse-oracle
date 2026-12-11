---
title: "PP_ORDER_WORKFLOW"
order: 16
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fd5149
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PP_ORDER_WORKFLOW

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_Workflow`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `workflowtype` | character(1) |  |  | Workflow Type |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_wf_node_id` | numeric(10,0) |  |  | Node | [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  |
| `ad_wf_responsible_id` | numeric(10,0) |  |  | Workflow Responsible | [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) |  |  |
| `ad_workflowprocessor_id` | numeric(10,0) |  |  | Workflow Processor | [AD_WORKFLOWPROCESSOR](../../../source/data-model/ad/ad_workflowprocessor.md) |  |  |
| `ad_workflow_id` | numeric(10,0) |  | yes | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `accesslevel` | character(1) |  | yes | Data Access Level |  |  |  |
| `author` | character varying(20) |  | yes | Author |  |  |  |
| `cost` | numeric |  |  | Cost |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `documentno` | character varying(32) |  |  | Document No |  |  |  |
| `duration` | numeric(10,0) |  | yes | Duration |  |  |  |
| `durationunit` | character(1) |  | yes | Duration Unit |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isdefault` | character(1) |  |  | Default |  |  |  |
| `limit` | numeric(10,0) |  | yes | Duration Limit |  |  |  |
| `movingtime` | numeric(10,0) |  |  | Moving Time |  |  |  |
| `pp_order_id` | numeric(10,0) |  | yes | Manufacturing Order | [PP_ORDER](../../../source/data-model/pp/pp_order.md) |  |  |
| `pp_order_node_id` | numeric(10,0) |  |  | Manufacturing Order Activity | [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) |  |  |
| `pp_order_workflow_id` | numeric(10,0) | PK | yes | Manufacturing Order Workflow |  |  |  |
| `priority` | numeric(10,0) |  | yes | Priority |  |  |  |
| `processtype` | character(2) |  |  | Process Type |  |  |  |
| `publishstatus` | character(1) |  | yes | Publication Status |  |  |  |
| `qtybatchsize` | numeric |  |  | Qty Batch Size |  |  |  |
| `queuingtime` | numeric(10,0) |  |  | Queuing Time |  |  |  |
| `s_resource_id` | numeric(10,0) |  |  | Resource | [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  |
| `setuptime` | numeric(10,0) |  |  | Setup Time |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `validfrom` | timestamp without time zone |  |  | Valid from |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `validateworkflow` | character(1) |  |  | Validate Workflow |  |  |  |
| `value` | character varying(240) |  |  | Search Key |  |  |  |
| `version` | numeric(10,0) |  | yes | Version |  |  |  |
| `waitingtime` | numeric(10,0) |  | yes | Waiting Time |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `workingtime` | numeric(10,0) |  |  | Working Time |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `yield` | numeric(10,0) |  |  | Yield % |  |  |  |
| `unitscycles` | numeric |  |  | Units by Cycles |  |  |  |
| `overlapunits` | numeric |  |  | Overlap Units |  |  |  |
| `pp_order_workflow_uu` | character varying(36) |  |  | PP_Order_Workflow_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pp_order_workflow.pp_order_workflow_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_workflow.pp_order_workflow_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | pp_order_workflow.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | pp_order_workflow.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | pp_order_workflow.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | pp_order_workflow.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | pp_order_workflow.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [AD_WORKFLOWPROCESSOR](../../../source/data-model/ad/ad_workflowprocessor.md) | pp_order_workflow.ad_workflowprocessor_id → ad_workflowprocessor.ad_workflowprocessor_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order_workflow.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_workflow.pp_order_node_id → pp_order_node.pp_order_node_id | NO ACTION |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | pp_order_workflow.s_resource_id → s_resource.s_resource_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.pp_order_workflow_id → pp_order_workflow.pp_order_workflow_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.pp_order_workflow_id → pp_order_workflow.pp_order_workflow_id | NO ACTION |
| [PP_ORDER_NODE_ASSET](../../../source/data-model/pp/pp_order_node_asset.md) | pp_order_node_asset.pp_order_workflow_id → pp_order_workflow.pp_order_workflow_id | NO ACTION |
| [PP_ORDER_NODE_PRODUCT](../../../source/data-model/pp/pp_order_node_product.md) | pp_order_node_product.pp_order_workflow_id → pp_order_workflow.pp_order_workflow_id | NO ACTION |
| [PP_ORDER_WORKFLOW_TRL](../../../source/data-model/pp/pp_order_workflow_trl.md) | pp_order_workflow_trl.pp_order_workflow_id → pp_order_workflow.pp_order_workflow_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ PP_ORDER_WORKFLOW : ""
  AD_TABLE ||--o{ PP_ORDER_WORKFLOW : ""
  AD_WF_NODE ||--o{ PP_ORDER_WORKFLOW : ""
  AD_WF_RESPONSIBLE ||--o{ PP_ORDER_WORKFLOW : ""
  AD_WORKFLOW ||--o{ PP_ORDER_WORKFLOW : ""
  AD_WORKFLOWPROCESSOR ||--o{ PP_ORDER_WORKFLOW : ""
  PP_ORDER ||--o{ PP_ORDER_WORKFLOW : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_WORKFLOW : ""
  PP_ORDER_WORKFLOW ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_NODE : ""
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_NODE_ASSET : ""
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_NODE_PRODUCT : ""
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_WORKFLOW_TRL : ""
  S_RESOURCE ||--o{ PP_ORDER_WORKFLOW : ""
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
| routine | `pp_order_workflow_header_v` | read |  |  |
| routine | `pp_order_workflow_header_vt` | read |  |  |
| routine | `rv_pp_order_workflow` | read |  |  |

## Schema history

54 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.Cost.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.pp_order_workflow.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
