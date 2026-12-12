---
title: "AD_WORKFLOW"
order: 255
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f39914
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WORKFLOW

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Workflow`, access level 6 - System - Client.

## Columns

48 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_workflow_id` | Workflow | numeric(10,0) | PK | yes |  | Workflow or combination of tasks |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | text |  |  |  | Comment or Hint |
| `accesslevel` | Data Access Level | character(1) |  | yes | `1` Organization, `2` Client only, `3` Client+Organization, [3 more](#codes) | Access Level required |
| `ad_wf_node_id` | Node | numeric(10,0) | → [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  | Workflow Node (activity), step or process |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `durationunit` | Duration Unit | character(1) |  |  | `D` Day, `M` Month, `Y` Year, [3 more](#codes) | Unit of Duration |
| `author` | Author | character varying(20) |  | yes |  | Author/Creator of the Entity; default `'ComPiere'::character varying` |
| `version` | Version | numeric(10,0) |  | yes |  | Version of the table definition; default `0` |
| `validfrom` | Valid from | timestamp without time zone |  |  |  | Valid from including this date (first day) |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `priority` | Priority | numeric(10,0) |  |  |  | Indicates if this request is of a high, medium or low priority. |
| `limit` | Duration Limit | numeric(10,0) |  |  |  | Maximum Duration in Duration Unit |
| `duration` | Duration | numeric(10,0) |  | yes |  | Normal Duration in Duration Unit; default `0` |
| `cost` | Cost | numeric |  | yes |  | Cost information |
| `workingtime` | Working Time | numeric(10,0) |  | yes |  | Workflow Simulation Execution Time; default `0` |
| `waitingtime` | Waiting Time | numeric(10,0) |  | yes |  | Workflow Simulation Waiting time; default `0` |
| `ad_wf_responsible_id` | Workflow Responsible | numeric(10,0) | → [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) |  |  | Responsible for Workflow Execution |
| `publishstatus` | Publication Status | character(1) |  | yes | `R` Released, `T` Test, `U` Under Revision, [1 more](#codes) | Status of Publication |
| `ad_workflowprocessor_id` | Workflow Processor | numeric(10,0) | → [AD_WORKFLOWPROCESSOR](../../../source/data-model/ad/ad_workflowprocessor.md) |  |  | Workflow Processor Server |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  | Database Table information |
| `validateworkflow` | Validate Workflow | character(1) |  |  |  | Validate Workflow |
| `workflowtype` | Workflow Type | character(1) |  | yes | `G` General, `M` Manufacturing, `P` Document Process, [3 more](#codes) | Type of Workflow; default `'G'::bpchar` |
| `docvaluelogic` | Document Value Logic | character varying(2000) |  |  |  | Logic to determine Workflow Start - If true, a workflow process is started for the document |
| `isvalid` | Valid | character(1) |  | yes | `Y` yes, `N` no | Element is valid; default `'N'::bpchar` |
| `s_resource_id` | Resource | numeric(10,0) | → [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  | Resource |
| `setuptime` | Setup Time | numeric(10,0) |  |  |  | Setup time before starting Production |
| `movingtime` | Moving Time | numeric(10,0) |  |  |  | Moving Time |
| `processtype` | Process Type | character(2) |  |  | `BF` Batch Flow, `CF` Continuous Flow, `DR` Dedicate Repetititive Flow, [3 more](#codes) | Process Type |
| `documentno` | Document No | character varying(30) |  |  |  | Document sequence number of the document |
| `qtybatchsize` | Qty Batch Size | numeric |  |  |  | Qty Batch Size; default `(1)::numeric` |
| `queuingtime` | Queuing Time | numeric(10,0) |  |  |  | Queue time is the time a job waits at a work center before begin handled. |
| `isbetafunctionality` | Beta Functionality | character(1) |  | yes | `Y` yes, `N` no | This functionality is considered Beta; default `'N'::bpchar` |
| `yield` | Yield % | numeric(10,0) |  |  |  | The Yield is the percentage of a lot that is expected to be of acceptable wuality may fall below 100 percent; default `(100)::numeric` |
| `unitscycles` | Units by Cycles | numeric |  |  |  | The Units by Cycles are defined for process type  Flow Repetitive Dedicated and  indicated the product to be manufactured on a production line for duration unit. |
| `overlapunits` | Overlap Units | numeric |  |  |  | Overlap Units are number of units that must be completed before they are moved the next activity |
| `ad_workflow_uu` | AD_Workflow_UU | character varying(36) |  |  |  | AD_Workflow_UU; default `NULL::character varying` |
| `ad_ctxhelp_id` | Context Help | numeric(10,0) | → [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  | Context Help; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ad_workflow.ad_workflow_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_workflow.ad_workflow_isbetafunctionality_check` | `isbetafunctionality = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_workflow.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) | ad_workflow.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_workflow.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_workflow.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_workflow.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_workflow.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | ad_workflow.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | NO ACTION |
| [AD_WORKFLOWPROCESSOR](../../../source/data-model/ad/ad_workflowprocessor.md) | ad_workflow.ad_workflowprocessor_id → ad_workflowprocessor.ad_workflowprocessor_id | SET NULL |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | ad_workflow.s_resource_id → s_resource.s_resource_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_menu.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [AD_PACKAGE_EXP_COMMON](../../../source/data-model/ad/ad_package_exp_common.md) | ad_package_exp_common.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_process.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [AD_WF_ACTIVITY](../../../source/data-model/ad/ad_wf_activity.md) | ad_wf_activity.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [AD_WF_BLOCK](../../../source/data-model/ad/ad_wf_block.md) | ad_wf_block.ad_workflow_id → ad_workflow.ad_workflow_id | CASCADE |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_workflow_id → ad_workflow.ad_workflow_id | CASCADE |
| [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | ad_wf_process.ad_workflow_id → ad_workflow.ad_workflow_id | CASCADE |
| [AD_WORKFLOW_ACCESS](../../../source/data-model/ad/ad_workflow_access.md) | ad_workflow_access.ad_workflow_id → ad_workflow.ad_workflow_id | CASCADE |
| [AD_WORKFLOW_TRL](../../../source/data-model/ad/ad_workflow_trl.md) | ad_workflow_trl.ad_workflow_id → ad_workflow.ad_workflow_id | CASCADE |
| [ASP_CLIENTEXCEPTION](../../../source/data-model/asp/asp_clientexception.md) | asp_clientexception.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [ASP_WORKFLOW](../../../source/data-model/asp/asp_workflow.md) | asp_workflow.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| `I_PRODUCTPLANNING` | i_productplanning.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [PP_ORDER_COST](../../../source/data-model/pp/pp_order_cost.md) | pp_order_cost.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_workflow.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [PP_PRODUCT_PLANNING](../../../source/data-model/pp/pp_product_planning.md) | pp_product_planning.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [QM_SPECIFICATION](../../../source/data-model/qm/qm_specification.md) | qm_specification.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_WORKFLOW : ""
  AD_CTXHELP ||--o{ AD_WORKFLOW : ""
  AD_ENTITYTYPE ||--o{ AD_WORKFLOW : ""
  AD_ORG ||--o{ AD_WORKFLOW : ""
  AD_TABLE ||--o{ AD_WORKFLOW : ""
  AD_WF_NODE ||--o{ AD_WORKFLOW : ""
  AD_WF_RESPONSIBLE ||--o{ AD_WORKFLOW : ""
  AD_WORKFLOW ||--o{ AD_MENU : ""
  AD_WORKFLOW ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_WORKFLOW ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_WORKFLOW ||--o{ AD_PROCESS : ""
  AD_WORKFLOW ||--o{ AD_WF_ACTIVITY : ""
  AD_WORKFLOW ||--o{ AD_WF_BLOCK : ""
  AD_WORKFLOW ||--o{ AD_WF_NODE : ""
  AD_WORKFLOW ||--o{ AD_WF_PROCESS : ""
  AD_WORKFLOW ||--o{ AD_WORKFLOW_ACCESS : ""
  AD_WORKFLOW ||--o{ AD_WORKFLOW_TRL : ""
  AD_WORKFLOW ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_WORKFLOW ||--o{ ASP_WORKFLOW : ""
  AD_WORKFLOW ||--o{ HR_PROCESS : ""
  AD_WORKFLOW ||--o{ I_PRODUCTPLANNING : ""
  AD_WORKFLOW ||--o{ PP_ORDER : ""
  AD_WORKFLOW ||--o{ PP_ORDER_COST : ""
  AD_WORKFLOW ||--o{ PP_ORDER_NODE : ""
  AD_WORKFLOW ||--o{ PP_ORDER_WORKFLOW : ""
  AD_WORKFLOW ||--o{ PP_PRODUCT_PLANNING : ""
  AD_WORKFLOW ||--o{ QM_SPECIFICATION : ""
  AD_WORKFLOWPROCESSOR ||--o{ AD_WORKFLOW : ""
  S_RESOURCE ||--o{ AD_WORKFLOW : ""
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
| `WORKFLOWTYPE` | `G` | General |
| `WORKFLOWTYPE` | `M` | Manufacturing |
| `WORKFLOWTYPE` | `P` | Document Process |
| `WORKFLOWTYPE` | `Q` | Quality |
| `WORKFLOWTYPE` | `V` | Document Value |
| `WORKFLOWTYPE` | `W` | Wizard |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.server` | read |
| component | `org.adempiere.ui` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read |

## Schema history

51 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_workflow.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
