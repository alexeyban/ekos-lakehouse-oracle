---
title: "PP_ORDER_NODE"
order: 11
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4ab67d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PP_ORDER_NODE

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_Node`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `ad_column_id` | numeric(10,0) |  |  | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `ad_form_id` | numeric(10,0) |  |  | Special Form | [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  |
| `ad_image_id` | numeric(10,0) |  |  | Image | [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `ad_task_id` | numeric(10,0) |  |  | OS Task | [AD_TASK](../../../source/data-model/ad/ad_task.md) |  |  |
| `ad_wf_block_id` | numeric(10,0) |  |  | Workflow Block | [AD_WF_BLOCK](../../../source/data-model/ad/ad_wf_block.md) |  |  |
| `ad_wf_node_id` | numeric(10,0) |  | yes | Node | [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  |
| `ad_wf_responsible_id` | numeric(10,0) |  |  | Workflow Responsible | [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `ad_workflow_id` | numeric(10,0) |  | yes | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `action` | character(1) |  | yes | Action |  |  |  |
| `attributename` | character varying(60) |  |  | Attribute Name |  |  |  |
| `attributevalue` | character varying(60) |  |  | Attribute Value |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `cost` | numeric |  | yes | Cost |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `datefinish` | timestamp without time zone |  |  | Finish Date |  |  |  |
| `datefinishschedule` | timestamp without time zone |  |  | Date Finish Schedule |  |  |  |
| `datestart` | timestamp without time zone |  |  | Date Start |  |  |  |
| `datestartschedule` | timestamp without time zone |  |  | Date Start Schedule |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `docaction` | character(2) |  |  | Document Action |  |  |  |
| `docstatus` | character(2) |  |  | Document Status |  |  |  |
| `duration` | numeric(10,0) |  |  | Duration |  |  |  |
| `durationreal` | numeric(10,0) |  |  | Duration Real |  |  |  |
| `durationrequiered` | numeric(10,0) |  |  | Duration Required |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `finishmode` | character(1) |  |  | Finish Mode |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `iscentrallymaintained` | character(1) |  | yes | Centrally maintained |  |  |  |
| `ismilestone` | character(1) |  |  | Is Milestone |  |  |  |
| `issubcontracting` | character(1) |  |  | Is Subcontracting |  |  |  |
| `joinelement` | character(1) |  | yes | Join Element |  |  |  |
| `limit` | numeric(10,0) |  | yes | Duration Limit |  |  |  |
| `movingtime` | numeric(10,0) |  |  | Moving Time |  |  |  |
| `overlapunits` | numeric(10,0) |  |  | Overlap Units |  |  |  |
| `pp_order_id` | numeric(10,0) |  | yes | Manufacturing Order | [PP_ORDER](../../../source/data-model/pp/pp_order.md) |  |  |
| `pp_order_node_id` | numeric(10,0) | PK | yes | Manufacturing Order Activity |  |  |  |
| `pp_order_workflow_id` | numeric(10,0) |  | yes | Manufacturing Order Workflow | [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) |  |  |
| `priority` | numeric(10,0) |  | yes | Priority |  |  |  |
| `qtydelivered` | numeric |  |  | Delivered Quantity |  |  |  |
| `qtyreject` | numeric |  |  | Qty Reject |  |  |  |
| `qtyrequiered` | numeric |  |  | Qty Required |  |  |  |
| `qtyscrap` | numeric |  |  | Scrap % |  |  |  |
| `queuingtime` | numeric(10,0) |  |  | Queuing Time |  |  |  |
| `s_resource_id` | numeric(10,0) |  |  | Resource | [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  |
| `setuptime` | numeric(10,0) |  |  | Setup Time |  |  |  |
| `setuptimereal` | numeric(10,0) |  |  | Setup Time Real |  |  |  |
| `setuptimerequiered` | numeric(10,0) |  |  | Setup Time Required |  |  |  |
| `splitelement` | character(1) |  | yes | Split Element |  |  |  |
| `startmode` | character(1) |  |  | Start Mode |  |  |  |
| `subflowexecution` | character(1) |  |  | Subflow Execution |  |  |  |
| `unitscycles` | numeric(10,0) |  |  | Units by Cycles |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `validfrom` | timestamp without time zone |  |  | Valid from |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `waitingtime` | numeric(10,0) |  | yes | Waiting Time |  |  |  |
| `workflow_id` | numeric(10,0) |  |  | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `workingtime` | numeric(10,0) |  | yes | Working Time |  |  |  |
| `xposition` | numeric(10,0) |  | yes | X Position |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `yposition` | numeric(10,0) |  | yes | Y Position |  |  |  |
| `yield` | numeric(10,0) |  |  | Yield % |  |  |  |
| `pp_order_node_uu` | character varying(36) |  |  | PP_Order_Node_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pp_order_node.pp_order_node_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_node.pp_order_node_iscentrallymaintained_check` | `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_node.pp_order_node_ismilestone_check` | `ismilestone = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_node.pp_order_node_issubcontracting_check` | `issubcontracting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | pp_order_node.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | pp_order_node.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | pp_order_node.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | pp_order_node.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | pp_order_node.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | pp_order_node.ad_task_id → ad_task.ad_task_id | NO ACTION |
| [AD_WF_BLOCK](../../../source/data-model/ad/ad_wf_block.md) | pp_order_node.ad_wf_block_id → ad_wf_block.ad_wf_block_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | pp_order_node.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | pp_order_node.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | pp_order_node.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | pp_order_node.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | pp_order_node.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order_node.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_node.pp_order_workflow_id → pp_order_workflow.pp_order_workflow_id | NO ACTION |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | pp_order_node.s_resource_id → s_resource.s_resource_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.pp_order_node_id → pp_order_node.pp_order_node_id | NO ACTION |
| [PP_ORDER_NODENEXT](../../../source/data-model/pp/pp_order_nodenext.md) | pp_order_nodenext.pp_order_next_id → pp_order_node.pp_order_node_id | NO ACTION |
| [PP_ORDER_NODE_ASSET](../../../source/data-model/pp/pp_order_node_asset.md) | pp_order_node_asset.pp_order_node_id → pp_order_node.pp_order_node_id | NO ACTION |
| [PP_ORDER_NODE_PRODUCT](../../../source/data-model/pp/pp_order_node_product.md) | pp_order_node_product.pp_order_node_id → pp_order_node.pp_order_node_id | NO ACTION |
| [PP_ORDER_NODE_TRL](../../../source/data-model/pp/pp_order_node_trl.md) | pp_order_node_trl.pp_order_node_id → pp_order_node.pp_order_node_id | NO ACTION |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_workflow.pp_order_node_id → pp_order_node.pp_order_node_id | NO ACTION |

```mermaid
erDiagram
  AD_COLUMN ||--o{ PP_ORDER_NODE : ""
  AD_ENTITYTYPE ||--o{ PP_ORDER_NODE : ""
  AD_FORM ||--o{ PP_ORDER_NODE : ""
  AD_IMAGE ||--o{ PP_ORDER_NODE : ""
  AD_PROCESS ||--o{ PP_ORDER_NODE : ""
  AD_TASK ||--o{ PP_ORDER_NODE : ""
  AD_WF_BLOCK ||--o{ PP_ORDER_NODE : ""
  AD_WF_NODE ||--o{ PP_ORDER_NODE : ""
  AD_WF_RESPONSIBLE ||--o{ PP_ORDER_NODE : ""
  AD_WINDOW ||--o{ PP_ORDER_NODE : ""
  AD_WORKFLOW ||--o{ PP_ORDER_NODE : ""
  C_BPARTNER ||--o{ PP_ORDER_NODE : ""
  PP_ORDER ||--o{ PP_ORDER_NODE : ""
  PP_ORDER_NODE ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_NODENEXT : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_NODE_ASSET : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_NODE_PRODUCT : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_NODE_TRL : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_WORKFLOW : ""
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_NODE : ""
  S_RESOURCE ||--o{ PP_ORDER_NODE : ""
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
| routine | `pp_order_node_v` | read |  |  |
| routine | `pp_order_node_vt` | read |  |  |
| routine | `rv_pp_operation_activity` | read |  |  |
| routine | `rv_pp_order_workflow` | read |  |  |

## Schema history

68 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.pp_order_node.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
