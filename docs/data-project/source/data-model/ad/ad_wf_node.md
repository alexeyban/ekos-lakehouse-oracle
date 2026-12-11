---
title: "AD_WF_NODE"
order: 240
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bab45c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_WF_NODE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_Node`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_wf_node_id` | numeric(10,0) | PK | yes | Node |  |  |  |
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
| `ad_workflow_id` | numeric(10,0) |  | yes | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `iscentrallymaintained` | character(1) |  | yes | Centrally maintained |  |  |  |
| `action` | character(1) |  | yes | Action |  |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `workflow_id` | numeric(10,0) |  |  | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `ad_task_id` | numeric(10,0) |  |  | OS Task | [AD_TASK](../../../source/data-model/ad/ad_task.md) |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `ad_form_id` | numeric(10,0) |  |  | Special Form | [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `xposition` | numeric(10,0) |  | yes | X Position |  |  |  |
| `yposition` | numeric(10,0) |  | yes | Y Position |  |  |  |
| `ad_wf_block_id` | numeric(10,0) |  |  | Workflow Block | [AD_WF_BLOCK](../../../source/data-model/ad/ad_wf_block.md) |  |  |
| `subflowexecution` | character(1) |  |  | Subflow Execution |  |  |  |
| `startmode` | character(1) |  |  | Start Mode |  |  |  |
| `finishmode` | character(1) |  |  | Finish Mode |  |  |  |
| `limit` | numeric(10,0) |  | yes | Duration Limit |  |  |  |
| `priority` | numeric(10,0) |  |  | Priority |  |  |  |
| `duration` | numeric(10,0) |  | yes | Duration |  |  |  |
| `cost` | numeric |  | yes | Cost |  |  |  |
| `workingtime` | numeric(10,0) |  |  | Working Time |  |  |  |
| `waitingtime` | numeric(10,0) |  | yes | Waiting Time |  |  |  |
| `ad_wf_responsible_id` | numeric(10,0) |  |  | Workflow Responsible | [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) |  |  |
| `ad_image_id` | numeric(10,0) |  |  | Image | [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  |
| `joinelement` | character(1) |  | yes | Join Element |  |  |  |
| `splitelement` | character(1) |  | yes | Split Element |  |  |  |
| `waittime` | numeric(10,0) |  |  | Wait Time |  |  |  |
| `ad_column_id` | numeric(10,0) |  |  | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `attributename` | character varying(60) |  |  | Attribute Name |  |  |  |
| `attributevalue` | character varying(60) |  |  | Attribute Value |  |  |  |
| `docaction` | character(2) |  |  | Document Action |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `dynpriorityunit` | character(1) |  |  | Dynamic Priority Unit |  |  |  |
| `dynprioritychange` | numeric |  |  | Dynamic Priority Change |  |  |  |
| `emailrecipient` | character(1) |  |  | EMail Recipient |  |  |  |
| `email` | character varying(60) |  |  | EMail Address |  |  |  |
| `r_mailtext_id` | numeric(10,0) |  |  | Mail Template | [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `ismilestone` | character(1) |  |  | Is Milestone |  |  |  |
| `issubcontracting` | character(1) |  |  | Is Subcontracting |  |  |  |
| `unitscycles` | numeric |  |  | Units by Cycles |  |  |  |
| `movingtime` | numeric(10,0) |  |  | Moving Time |  |  |  |
| `overlapunits` | numeric(10,0) |  |  | Overlap Units |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `queuingtime` | numeric(10,0) |  |  | Queuing Time |  |  |  |
| `s_resource_id` | numeric(10,0) |  |  | Resource | [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  |
| `setuptime` | numeric(10,0) |  |  | Setup Time |  |  |  |
| `validfrom` | timestamp without time zone |  |  | Valid from |  |  |  |
| `yield` | numeric(10,0) |  |  | Yield % |  |  |  |
| `ad_wf_node_uu` | character varying(36) |  |  | AD_WF_Node_UU |  |  |  |
| `ad_ctxhelp_id` | numeric(10,0) |  |  | Context Help | [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  |
| `ad_infowindow_id` | numeric(10,0) |  |  | Info Window | [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  |
| `isattacheddocumenttoemail` | character(1) |  | yes | Attached Document |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_wf_node.ad_wf_node_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_wf_node.ad_wf_node_isattacheddocumenttoemail_check` | `isattacheddocumenttoemail = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_wf_node.ad_wf_node_iscentrallymaintained_check` | `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_wf_node.ad_wf_node_ismilestone_check` | `ismilestone = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_wf_node.ad_wf_node_issubcontracting_check` | `issubcontracting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_wf_node.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_wf_node.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) | ad_wf_node.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_wf_node.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_wf_node.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | ad_wf_node.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_wf_node.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_wf_node.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_wf_node.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | ad_wf_node.ad_task_id → ad_task.ad_task_id | NO ACTION |
| [AD_WF_BLOCK](../../../source/data-model/ad/ad_wf_block.md) | ad_wf_node.ad_wf_block_id → ad_wf_block.ad_wf_block_id | SET NULL |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | ad_wf_node.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_wf_node.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_wf_node.ad_workflow_id → ad_workflow.ad_workflow_id | CASCADE |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | ad_wf_node.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) | ad_wf_node.r_mailtext_id → r_mailtext.r_mailtext_id | NO ACTION |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | ad_wf_node.s_resource_id → s_resource.s_resource_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_WF_ACTIVITY](../../../source/data-model/ad/ad_wf_activity.md) | ad_wf_activity.ad_wf_node_id → ad_wf_node.ad_wf_node_id | CASCADE |
| [AD_WF_EVENTAUDIT](../../../source/data-model/ad/ad_wf_eventaudit.md) | ad_wf_eventaudit.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [AD_WF_NODENEXT](../../../source/data-model/ad/ad_wf_nodenext.md) | ad_wf_nodenext.ad_wf_node_id → ad_wf_node.ad_wf_node_id | CASCADE |
| [AD_WF_NODE_PARA](../../../source/data-model/ad/ad_wf_node_para.md) | ad_wf_node_para.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [AD_WF_NODE_TRL](../../../source/data-model/ad/ad_wf_node_trl.md) | ad_wf_node_trl.ad_wf_node_id → ad_wf_node.ad_wf_node_id | CASCADE |
| [AD_WIZARDPROCESS](../../../source/data-model/ad/ad_wizardprocess.md) | ad_wizardprocess.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_workflow.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [ASP_CLIENTEXCEPTION](../../../source/data-model/asp/asp_clientexception.md) | asp_clientexception.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [PP_ORDER_NODENEXT](../../../source/data-model/pp/pp_order_nodenext.md) | pp_order_nodenext.ad_wf_next_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_workflow.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [PP_WF_NODE_ASSET](../../../source/data-model/pp/pp_wf_node_asset.md) | pp_wf_node_asset.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [PP_WF_NODE_PRODUCT](../../../source/data-model/pp/pp_wf_node_product.md) | pp_wf_node_product.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_WF_NODE : ""
  AD_COLUMN ||--o{ AD_WF_NODE : ""
  AD_CTXHELP ||--o{ AD_WF_NODE : ""
  AD_ENTITYTYPE ||--o{ AD_WF_NODE : ""
  AD_FORM ||--o{ AD_WF_NODE : ""
  AD_IMAGE ||--o{ AD_WF_NODE : ""
  AD_INFOWINDOW ||--o{ AD_WF_NODE : ""
  AD_ORG ||--o{ AD_WF_NODE : ""
  AD_PROCESS ||--o{ AD_WF_NODE : ""
  AD_TASK ||--o{ AD_WF_NODE : ""
  AD_WF_BLOCK ||--o{ AD_WF_NODE : ""
  AD_WF_NODE ||--o{ AD_WF_ACTIVITY : ""
  AD_WF_NODE ||--o{ AD_WF_EVENTAUDIT : ""
  AD_WF_NODE ||--o{ AD_WF_NODENEXT : ""
  AD_WF_NODE ||--o{ AD_WF_NODE_PARA : ""
  AD_WF_NODE ||--o{ AD_WF_NODE_TRL : ""
  AD_WF_NODE ||--o{ AD_WIZARDPROCESS : ""
  AD_WF_NODE ||--o{ AD_WORKFLOW : ""
  AD_WF_NODE ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_WF_NODE ||--o{ PP_ORDER_NODE : ""
  AD_WF_NODE ||--o{ PP_ORDER_NODENEXT : ""
  AD_WF_NODE ||--o{ PP_ORDER_WORKFLOW : ""
  AD_WF_NODE ||--o{ PP_WF_NODE_ASSET : ""
  AD_WF_NODE ||--o{ PP_WF_NODE_PRODUCT : ""
  AD_WF_RESPONSIBLE ||--o{ AD_WF_NODE : ""
  AD_WINDOW ||--o{ AD_WF_NODE : ""
  AD_WORKFLOW ||--o{ AD_WF_NODE : ""
  C_BPARTNER ||--o{ AD_WF_NODE : ""
  R_MAILTEXT ||--o{ AD_WF_NODE : ""
  S_RESOURCE ||--o{ AD_WF_NODE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 8 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read, update |  |  |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |
| component | `org.adempiere.server` | read |  |  |

## Schema history

70 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-04-19T09:45 | iD10 | `add_column` | IsAttachedDocumentToEmail | IDEMPIERE-5261 |
| 2022-04-19T09:45 | iD10 | `add_column` | IsAttachedDocumentToEmail | IDEMPIERE-5261 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_wf_node.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
