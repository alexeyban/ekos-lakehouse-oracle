---
title: "AD_WORKFLOW"
order: 255
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c7aad8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_WORKFLOW

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Workflow`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_workflow_id` | numeric(10,0) | PK | yes | Workflow |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | text |  |  | Comment/Help |  |  |  |
| `accesslevel` | character(1) |  | yes | Data Access Level |  |  |  |
| `ad_wf_node_id` | numeric(10,0) |  |  | Node | [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `durationunit` | character(1) |  |  | Duration Unit |  |  |  |
| `author` | character varying(20) |  | yes | Author |  |  |  |
| `version` | numeric(10,0) |  | yes | Version |  |  |  |
| `validfrom` | timestamp without time zone |  |  | Valid from |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `priority` | numeric(10,0) |  |  | Priority |  |  |  |
| `limit` | numeric(10,0) |  |  | Duration Limit |  |  |  |
| `duration` | numeric(10,0) |  | yes | Duration |  |  |  |
| `cost` | numeric |  | yes | Cost |  |  |  |
| `workingtime` | numeric(10,0) |  | yes | Working Time |  |  |  |
| `waitingtime` | numeric(10,0) |  | yes | Waiting Time |  |  |  |
| `ad_wf_responsible_id` | numeric(10,0) |  |  | Workflow Responsible | [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) |  |  |
| `publishstatus` | character(1) |  | yes | Publication Status |  |  |  |
| `ad_workflowprocessor_id` | numeric(10,0) |  |  | Workflow Processor | [AD_WORKFLOWPROCESSOR](../../../source/data-model/ad/ad_workflowprocessor.md) |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `validateworkflow` | character(1) |  |  | Validate Workflow |  |  |  |
| `workflowtype` | character(1) |  | yes | Workflow Type |  |  |  |
| `docvaluelogic` | character varying(2000) |  |  | Document Value Logic |  |  |  |
| `isvalid` | character(1) |  | yes | Valid |  |  |  |
| `s_resource_id` | numeric(10,0) |  |  | Resource | [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  |
| `setuptime` | numeric(10,0) |  |  | Setup Time |  |  |  |
| `movingtime` | numeric(10,0) |  |  | Moving Time |  |  |  |
| `processtype` | character(2) |  |  | Process Type |  |  |  |
| `documentno` | character varying(30) |  |  | Document No |  |  |  |
| `qtybatchsize` | numeric |  |  | Qty Batch Size |  |  |  |
| `queuingtime` | numeric(10,0) |  |  | Queuing Time |  |  |  |
| `isbetafunctionality` | character(1) |  | yes | Beta Functionality |  |  |  |
| `yield` | numeric(10,0) |  |  | Yield % |  |  |  |
| `unitscycles` | numeric |  |  | Units by Cycles |  |  |  |
| `overlapunits` | numeric |  |  | Overlap Units |  |  |  |
| `ad_workflow_uu` | character varying(36) |  |  | AD_Workflow_UU |  |  |  |
| `ad_ctxhelp_id` | numeric(10,0) |  |  | Context Help | [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.server` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read |  |  |

## Schema history

51 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_workflow.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
