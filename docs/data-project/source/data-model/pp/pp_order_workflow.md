---
title: "PP_ORDER_WORKFLOW"
order: 16
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.8a76be
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_ORDER_WORKFLOW

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_Workflow`, access level 3 - Client - Org.

## Columns

47 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `workflowtype` | Workflow Type | character(1) |  |  | `M` Maintain, `Q` Query Only, `S` Single Record, [1 more](#codes) | Type of Workflow; default `'M'::bpchar` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  | Database Table information |
| `ad_wf_node_id` | Node | numeric(10,0) | → [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  | Workflow Node (activity), step or process |
| `ad_wf_responsible_id` | Workflow Responsible | numeric(10,0) | → [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) |  |  | Responsible for Workflow Execution |
| `ad_workflowprocessor_id` | Workflow Processor | numeric(10,0) | → [AD_WORKFLOWPROCESSOR](../../../source/data-model/ad/ad_workflowprocessor.md) |  |  | Workflow Processor Server |
| `ad_workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | yes |  | Workflow or combination of tasks |
| `accesslevel` | Data Access Level | character(1) |  | yes | `1` Organization, `2` Client only, `3` Client+Organization, [3 more](#codes) | Access Level required |
| `author` | Author | character varying(20) |  | yes |  | Author/Creator of the Entity |
| `cost` | Cost | numeric |  |  |  | Cost information |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `documentno` | Document No | character varying(32) |  |  |  | Document sequence number of the document |
| `duration` | Duration | numeric(10,0) |  | yes |  | Normal Duration in Duration Unit; default `(0)::numeric` |
| `durationunit` | Duration Unit | character(1) |  | yes | `D` Day, `M` Month, `Y` Year, [3 more](#codes) | Unit of Duration; default `'h'::bpchar` |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `isdefault` | Default | character(1) |  |  | `Y` yes, `N` no | Default value |
| `limit` | Duration Limit | numeric(10,0) |  | yes |  | Maximum Duration in Duration Unit |
| `movingtime` | Moving Time | numeric(10,0) |  |  |  | Moving Time |
| `pp_order_id` | Manufacturing Order | numeric(10,0) | → [PP_ORDER](../../../source/data-model/pp/pp_order.md) | yes |  | Manufacturing Order |
| `pp_order_node_id` | Manufacturing Order Activity | numeric(10,0) | → [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) |  |  | Workflow Node (activity), step or process |
| `pp_order_workflow_id` | Manufacturing Order Workflow | numeric(10,0) | PK | yes |  | Manufacturing Order Workflow |
| `priority` | Priority | numeric(10,0) |  | yes |  | Indicates if this request is of a high, medium or low priority. |
| `processtype` | Process Type | character(2) |  |  | `BF` Batch Flow, `CF` Continuous Flow, `DR` Dedicate Repetititive Flow, [3 more](#codes) | Process Type |
| `publishstatus` | Publication Status | character(1) |  | yes | `R` Released, `T` Test, `U` Under Revision, [1 more](#codes) | Status of Publication; default `'U'::bpchar` |
| `qtybatchsize` | Qty Batch Size | numeric |  |  |  | Qty Batch Size; default `(1)::numeric` |
| `queuingtime` | Queuing Time | numeric(10,0) |  |  |  | Queue time is the time a job waits at a work center before begin handled. |
| `s_resource_id` | Resource | numeric(10,0) | → [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  | Resource |
| `setuptime` | Setup Time | numeric(10,0) |  |  |  | Setup time before starting Production |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `validfrom` | Valid from | timestamp without time zone |  |  |  | Valid from including this date (first day) |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `validateworkflow` | Validate Workflow | character(1) |  |  |  | Validate Workflow |
| `value` | Search Key | character varying(240) |  |  |  | Search key for the record in the format required - must be unique |
| `version` | Version | numeric(10,0) |  | yes |  | Version of the table definition |
| `waitingtime` | Waiting Time | numeric(10,0) |  | yes |  | Workflow Simulation Waiting time |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `workingtime` | Working Time | numeric(10,0) |  |  |  | Workflow Simulation Execution Time |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `yield` | Yield % | numeric(10,0) |  |  |  | The Yield is the percentage of a lot that is expected to be of acceptable wuality may fall below 100 percent; default `(100)::numeric` |
| `unitscycles` | Units by Cycles | numeric |  |  |  | The Units by Cycles are defined for process type  Flow Repetitive Dedicated and  indicated the product to be manufactured on a production line for duration unit. |
| `overlapunits` | Overlap Units | numeric |  |  |  | Overlap Units are number of units that must be completed before they are moved the next activity |
| `pp_order_workflow_uu` | PP_Order_Workflow_UU | character varying(36) |  |  |  | PP_Order_Workflow_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pp_order_workflow.pp_order_workflow_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_workflow.pp_order_workflow_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 9 rows).

| table | columns |
|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | pp_order_workflow.entitytype → ad_entitytype.entitytype |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | pp_order_workflow.ad_table_id → ad_table.ad_table_id |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | pp_order_workflow.ad_wf_node_id → ad_wf_node.ad_wf_node_id |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | pp_order_workflow.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | pp_order_workflow.ad_workflow_id → ad_workflow.ad_workflow_id |
| [AD_WORKFLOWPROCESSOR](../../../source/data-model/ad/ad_workflowprocessor.md) | pp_order_workflow.ad_workflowprocessor_id → ad_workflowprocessor.ad_workflowprocessor_id |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order_workflow.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_workflow.pp_order_node_id → pp_order_node.pp_order_node_id |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | pp_order_workflow.s_resource_id → s_resource.s_resource_id |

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

## Codes

The values the application's code names for 5 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACCESSLEVEL` | `1` | Organization |
| `ACCESSLEVEL` | `2` | Client only |
| `ACCESSLEVEL` | `3` | Client+Organization |
| `ACCESSLEVEL` | `4` | System only |
| `ACCESSLEVEL` | `6` | System+Client |
| `ACCESSLEVEL` | `7` | All |
| `DURATIONUNIT` | `D` | Day |
| `DURATIONUNIT` | `M` | Month |
| `DURATIONUNIT` | `Y` | Year |
| `DURATIONUNIT` | `h` | hour |
| `DURATIONUNIT` | `m` | minute |
| `DURATIONUNIT` | `s` | second |
| `PROCESSTYPE` | `BF` | Batch Flow |
| `PROCESSTYPE` | `CF` | Continuous Flow |
| `PROCESSTYPE` | `DR` | Dedicate Repetititive Flow |
| `PROCESSTYPE` | `JS` | Job Shop |
| `PROCESSTYPE` | `MR` | Mixed Repetitive Flow |
| `PROCESSTYPE` | `PL` | Plant |
| `PUBLISHSTATUS` | `R` | Released |
| `PUBLISHSTATUS` | `T` | Test |
| `PUBLISHSTATUS` | `U` | Under Revision |
| `PUBLISHSTATUS` | `V` | Void |
| `WORKFLOWTYPE` | `M` | Maintain |
| `WORKFLOWTYPE` | `Q` | Query Only |
| `WORKFLOWTYPE` | `S` | Single Record |
| `WORKFLOWTYPE` | `T` | Transaction |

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
| routine | `pp_order_workflow_header_v` | read |
| routine | `pp_order_workflow_header_vt` | read |
| routine | `rv_pp_order_workflow` | read |

## Schema history

54 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.Cost.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_order_workflow.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
