---
title: "PP_ORDER_NODE"
order: 11
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ac1b7e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_ORDER_NODE

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_Node`, access level 3 - Client - Org.

## Columns

70 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table |
| `ad_form_id` | Special Form | numeric(10,0) | → [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  | Special Form |
| `ad_image_id` | Image | numeric(10,0) | → [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  | Image or Icon |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report |
| `ad_task_id` | OS Task | numeric(10,0) | → [AD_TASK](../../../source/data-model/ad/ad_task.md) |  |  | Operation System Task |
| `ad_wf_block_id` | Workflow Block | numeric(10,0) | → [AD_WF_BLOCK](../../../source/data-model/ad/ad_wf_block.md) |  |  | Workflow Transaction Execution Block |
| `ad_wf_node_id` | Node | numeric(10,0) | → [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | yes |  | Workflow Node (activity), step or process |
| `ad_wf_responsible_id` | Workflow Responsible | numeric(10,0) | → [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) |  |  | Responsible for Workflow Execution |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window |
| `ad_workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | yes |  | Workflow or combination of tasks |
| `action` | Action | character(1) |  | yes | `B` User Workbench, `C` User Choice, `D` Document Action, [10 more](#codes) | Indicates the Action to be performed; default `'N'::bpchar` |
| `attributename` | Attribute Name | character varying(60) |  |  |  | Name of the Attribute |
| `attributevalue` | Attribute Value | character varying(60) |  |  |  | Value of the Attribute |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `cost` | Cost | numeric |  | yes |  | Cost information |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `datefinish` | Finish Date | timestamp without time zone |  |  |  | Finish or (planned) completion date |
| `datefinishschedule` | Date Finish Schedule | timestamp without time zone |  |  |  | Scheduled Finish date for this Order |
| `datestart` | Date Start | timestamp without time zone |  |  |  | Date Start for this Order |
| `datestartschedule` | Date Start Schedule | timestamp without time zone |  |  |  | Scheduled start date for this Order |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `docaction` | Document Action | character(2) |  |  | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document |
| `docstatus` | Document Status | character(2) |  |  | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document |
| `duration` | Duration | numeric(10,0) |  |  |  | Normal Duration in Duration Unit; default `(0)::numeric` |
| `durationreal` | Duration Real | numeric(10,0) |  |  |  | Duration Real |
| `durationrequiered` | Duration Required | numeric(10,0) |  |  |  | Duration Required |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `finishmode` | Finish Mode | character(1) |  |  | `A` Automatic, `M` Manual | Workflow Activity Finish Mode |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `iscentrallymaintained` | Centrally maintained | character(1) |  | yes | `Y` yes, `N` no | Information maintained in System Element table |
| `ismilestone` | Is Milestone | character(1) |  |  | `Y` yes, `N` no | Is Milestone |
| `issubcontracting` | Is Subcontracting | character(1) |  |  | `Y` yes, `N` no | Is Subcontracting |
| `joinelement` | Join Element | character(1) |  | yes | `A` AND, `X` XOR | Semantics for multiple incoming Transitions; default `'X'::bpchar` |
| `limit` | Duration Limit | numeric(10,0) |  | yes |  | Maximum Duration in Duration Unit |
| `movingtime` | Moving Time | numeric(10,0) |  |  |  | Moving Time |
| `overlapunits` | Overlap Units | numeric(10,0) |  |  |  | Overlap Units are number of units that must be completed before they are moved the next activity |
| `pp_order_id` | Manufacturing Order | numeric(10,0) | → [PP_ORDER](../../../source/data-model/pp/pp_order.md) | yes |  | Manufacturing Order |
| `pp_order_node_id` | Manufacturing Order Activity | numeric(10,0) | PK | yes |  | Workflow Node (activity), step or process |
| `pp_order_workflow_id` | Manufacturing Order Workflow | numeric(10,0) | → [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | yes |  | Manufacturing Order Workflow |
| `priority` | Priority | numeric(10,0) |  | yes |  | Indicates if this request is of a high, medium or low priority. |
| `qtydelivered` | Delivered Quantity | numeric |  |  |  | Delivered Quantity |
| `qtyreject` | Qty Reject | numeric |  |  |  | Qty Reject |
| `qtyrequiered` | Qty Required | numeric |  |  |  | Qty Required |
| `qtyscrap` | Scrap % | numeric |  |  |  | Scrap % Quantity for this component |
| `queuingtime` | Queuing Time | numeric(10,0) |  |  |  | Queue time is the time a job waits at a work center before begin handled. |
| `s_resource_id` | Resource | numeric(10,0) | → [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  | Resource |
| `setuptime` | Setup Time | numeric(10,0) |  |  |  | Setup time before starting Production |
| `setuptimereal` | Setup Time Real | numeric(10,0) |  |  |  | Setup Time Real |
| `setuptimerequiered` | Setup Time Required | numeric(10,0) |  |  |  | Setup Time Required |
| `splitelement` | Split Element | character(1) |  | yes | `A` AND, `X` XOR | Semantics for multiple outgoing Transitions; default `'X'::bpchar` |
| `startmode` | Start Mode | character(1) |  |  | `A` Automatic, `M` Manual | Workflow Activity Start Mode |
| `subflowexecution` | Subflow Execution | character(1) |  |  | `A` Asynchronously, `S` Synchronously | Mode how the sub-workflow is executed |
| `unitscycles` | Units by Cycles | numeric(10,0) |  |  |  | The Units by Cycles are defined for process type  Flow Repetitive Dedicated and  indicated the product to be manufactured on a production line for duration unit. |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `validfrom` | Valid from | timestamp without time zone |  |  |  | Valid from including this date (first day) |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `waitingtime` | Waiting Time | numeric(10,0) |  | yes |  | Workflow Simulation Waiting time |
| `workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) (code) |  |  | Workflow or tasks |
| `workingtime` | Working Time | numeric(10,0) |  | yes |  | Workflow Simulation Execution Time |
| `xposition` | X Position | numeric(10,0) |  | yes |  | Absolute X (horizontal) position in 1/72 of an inch |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `yposition` | Y Position | numeric(10,0) |  | yes |  | Absolute Y (vertical) position in 1/72 of an inch |
| `yield` | Yield % | numeric(10,0) |  |  |  | The Yield is the percentage of a lot that is expected to be of acceptable wuality may fall below 100 percent; default `(100)::numeric` |
| `pp_order_node_uu` | PP_Order_Node_UU | character varying(36) |  |  |  | PP_Order_Node_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pp_order_node.pp_order_node_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_node.pp_order_node_iscentrallymaintained_check` | `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_node.pp_order_node_ismilestone_check` | `ismilestone = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_node.pp_order_node_issubcontracting_check` | `issubcontracting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 15 rows).

| table | columns |
|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | pp_order_node.ad_column_id → ad_column.ad_column_id |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | pp_order_node.entitytype → ad_entitytype.entitytype |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | pp_order_node.ad_form_id → ad_form.ad_form_id |
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | pp_order_node.ad_image_id → ad_image.ad_image_id |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | pp_order_node.ad_process_id → ad_process.ad_process_id |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | pp_order_node.ad_task_id → ad_task.ad_task_id |
| [AD_WF_BLOCK](../../../source/data-model/ad/ad_wf_block.md) | pp_order_node.ad_wf_block_id → ad_wf_block.ad_wf_block_id |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | pp_order_node.ad_wf_node_id → ad_wf_node.ad_wf_node_id |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | pp_order_node.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | pp_order_node.ad_window_id → ad_window.ad_window_id |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | pp_order_node.ad_workflow_id → ad_workflow.ad_workflow_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | pp_order_node.c_bpartner_id → c_bpartner.c_bpartner_id |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order_node.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_node.pp_order_workflow_id → pp_order_workflow.pp_order_workflow_id |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | pp_order_node.s_resource_id → s_resource.s_resource_id |

**Declared — referenced by**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.pp_order_node_id → pp_order_node.pp_order_node_id |
| [PP_ORDER_NODENEXT](../../../source/data-model/pp/pp_order_nodenext.md) | pp_order_nodenext.pp_order_next_id → pp_order_node.pp_order_node_id |
| [PP_ORDER_NODE_ASSET](../../../source/data-model/pp/pp_order_node_asset.md) | pp_order_node_asset.pp_order_node_id → pp_order_node.pp_order_node_id |
| [PP_ORDER_NODE_PRODUCT](../../../source/data-model/pp/pp_order_node_product.md) | pp_order_node_product.pp_order_node_id → pp_order_node.pp_order_node_id |
| [PP_ORDER_NODE_TRL](../../../source/data-model/pp/pp_order_node_trl.md) | pp_order_node_trl.pp_order_node_id → pp_order_node.pp_order_node_id |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_workflow.pp_order_node_id → pp_order_node.pp_order_node_id |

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

## Codes

The values the application's code names for 8 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACTION` | `B` | User Workbench |
| `ACTION` | `C` | User Choice |
| `ACTION` | `D` | Document Action |
| `ACTION` | `F` | Sub Workflow |
| `ACTION` | `I` | User Info |
| `ACTION` | `M` | EMail |
| `ACTION` | `P` | Apps Process |
| `ACTION` | `R` | Apps Report |
| `ACTION` | `T` | Apps Task |
| `ACTION` | `V` | Set Variable |
| `ACTION` | `W` | User Window |
| `ACTION` | `X` | User Form |
| `ACTION` | `Z` | Wait (Sleep) |
| `DOCACTION` | `--` | &lt;None&gt; |
| `DOCACTION` | `AP` | Approve |
| `DOCACTION` | `CL` | Close |
| `DOCACTION` | `CO` | Complete |
| `DOCACTION` | `IN` | Invalidate |
| `DOCACTION` | `PO` | Post |
| `DOCACTION` | `PR` | Prepare |
| `DOCACTION` | `RA` | Reverse - Accrual |
| `DOCACTION` | `RC` | Reverse - Correct |
| `DOCACTION` | `RE` | Re-activate |
| `DOCACTION` | `RJ` | Reject |
| `DOCACTION` | `VO` | Void |
| `DOCACTION` | `WC` | Wait Complete |
| `DOCACTION` | `XL` | Unlock |
| `DOCSTATUS` | `??` | Unknown |
| `DOCSTATUS` | `AP` | Approved |
| `DOCSTATUS` | `CL` | Closed |
| `DOCSTATUS` | `CO` | Completed |
| `DOCSTATUS` | `DR` | Drafted |
| `DOCSTATUS` | `IN` | Invalid |
| `DOCSTATUS` | `IP` | In Progress |
| `DOCSTATUS` | `NA` | Not Approved |
| `DOCSTATUS` | `RE` | Reversed |
| `DOCSTATUS` | `VO` | Voided |
| `DOCSTATUS` | `WC` | Waiting Confirmation |
| `DOCSTATUS` | `WP` | Waiting Payment |
| `FINISHMODE` | `A` | Automatic |
| `FINISHMODE` | `M` | Manual |
| `JOINELEMENT` | `A` | AND |
| `JOINELEMENT` | `X` | XOR |
| `SPLITELEMENT` | `A` | AND |
| `SPLITELEMENT` | `X` | XOR |
| `STARTMODE` | `A` | Automatic |
| `STARTMODE` | `M` | Manual |
| `SUBFLOWEXECUTION` | `A` | Asynchronously |
| `SUBFLOWEXECUTION` | `S` | Synchronously |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| routine | `pp_order_node_v` | read |
| routine | `pp_order_node_vt` | read |
| routine | `rv_pp_operation_activity` | read |
| routine | `rv_pp_order_workflow` | read |

## Schema history

68 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_order_node.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
