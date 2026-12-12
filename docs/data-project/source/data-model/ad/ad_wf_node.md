---
title: "AD_WF_NODE"
order: 240
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.1f4d79
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WF_NODE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_Node`, access level 6 - System - Client.

## Columns

63 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_wf_node_id` | Node | numeric(10,0) | PK | yes |  | Workflow Node (activity), step or process |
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
| `ad_workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | yes |  | Workflow or combination of tasks |
| `iscentrallymaintained` | Centrally maintained | character(1) |  | yes | `Y` yes, `N` no | Information maintained in System Element table; default `'Y'::bpchar` |
| `action` | Action | character(1) |  | yes | `B` User Workbench, `C` User Choice, `D` Document Action, [10 more](#codes) | Indicates the Action to be performed |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window |
| `workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) (code) |  |  | Workflow or tasks |
| `ad_task_id` | OS Task | numeric(10,0) | → [AD_TASK](../../../source/data-model/ad/ad_task.md) |  |  | Operation System Task |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report |
| `ad_form_id` | Special Form | numeric(10,0) | → [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  | Special Form |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `xposition` | X Position | numeric(10,0) |  | yes |  | Absolute X (horizontal) position in 1/72 of an inch; default `0` |
| `yposition` | Y Position | numeric(10,0) |  | yes |  | Absolute Y (vertical) position in 1/72 of an inch; default `0` |
| `ad_wf_block_id` | Workflow Block | numeric(10,0) | → [AD_WF_BLOCK](../../../source/data-model/ad/ad_wf_block.md) |  |  | Workflow Transaction Execution Block |
| `subflowexecution` | Subflow Execution | character(1) |  |  | `A` Asynchronously, `S` Synchronously | Mode how the sub-workflow is executed |
| `startmode` | Start Mode | character(1) |  |  | `A` Automatic, `M` Manual | Workflow Activity Start Mode |
| `finishmode` | Finish Mode | character(1) |  |  | `A` Automatic, `M` Manual | Workflow Activity Finish Mode |
| `limit` | Duration Limit | numeric(10,0) |  | yes |  | Maximum Duration in Duration Unit; default `0` |
| `priority` | Priority | numeric(10,0) |  |  |  | Indicates if this request is of a high, medium or low priority. |
| `duration` | Duration | numeric(10,0) |  | yes |  | Normal Duration in Duration Unit; default `0` |
| `cost` | Cost | numeric |  | yes |  | Cost information; default `0` |
| `workingtime` | Working Time | numeric(10,0) |  |  |  | Workflow Simulation Execution Time |
| `waitingtime` | Waiting Time | numeric(10,0) |  | yes |  | Workflow Simulation Waiting time; default `0` |
| `ad_wf_responsible_id` | Workflow Responsible | numeric(10,0) | → [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) |  |  | Responsible for Workflow Execution |
| `ad_image_id` | Image | numeric(10,0) | → [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  | Image or Icon |
| `joinelement` | Join Element | character(1) |  | yes | `A` AND, `X` XOR | Semantics for multiple incoming Transitions |
| `splitelement` | Split Element | character(1) |  | yes | `A` AND, `X` XOR | Semantics for multiple outgoing Transitions |
| `waittime` | Wait Time | numeric(10,0) |  |  |  | Time in minutes to wait (sleep) |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table |
| `attributename` | Attribute Name | character varying(60) |  |  |  | Name of the Attribute |
| `attributevalue` | Attribute Value | character varying(60) |  |  |  | Value of the Attribute |
| `docaction` | Document Action | character(2) |  |  | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `dynpriorityunit` | Dynamic Priority Unit | character(1) |  |  | `D` Day, `H` Hour, `M` Minute | Change of priority when Activity is suspended waiting for user |
| `dynprioritychange` | Dynamic Priority Change | numeric |  |  |  | Change of priority when Activity is suspended waiting for user |
| `emailrecipient` | EMail Recipient | character(1) |  |  | `B` Document Business Partner, `D` Document Owner, `R` WF Responsible | Recipient of the EMail; ⚠️ may hold personal data (email) |
| `email` | EMail Address | character varying(60) |  |  |  | Electronic Mail Address; ⚠️ may hold personal data (email) |
| `r_mailtext_id` | Mail Template | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  |  | Text templates for mailings |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `ismilestone` | Is Milestone | character(1) |  |  | `Y` yes, `N` no | Is Milestone; default `'N'::bpchar` |
| `issubcontracting` | Is Subcontracting | character(1) |  |  | `Y` yes, `N` no | Is Subcontracting; default `'N'::bpchar` |
| `unitscycles` | Units by Cycles | numeric |  |  |  | The Units by Cycles are defined for process type  Flow Repetitive Dedicated and  indicated the product to be manufactured on a production line for duration unit.; default `(0)::numeric` |
| `movingtime` | Moving Time | numeric(10,0) |  |  |  | Moving Time |
| `overlapunits` | Overlap Units | numeric(10,0) |  |  |  | Overlap Units are number of units that must be completed before they are moved the next activity |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `queuingtime` | Queuing Time | numeric(10,0) |  |  |  | Queue time is the time a job waits at a work center before begin handled. |
| `s_resource_id` | Resource | numeric(10,0) | → [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  | Resource |
| `setuptime` | Setup Time | numeric(10,0) |  |  |  | Setup time before starting Production |
| `validfrom` | Valid from | timestamp without time zone |  |  |  | Valid from including this date (first day) |
| `yield` | Yield % | numeric(10,0) |  |  |  | The Yield is the percentage of a lot that is expected to be of acceptable wuality may fall below 100 percent; default `(100)::numeric` |
| `ad_wf_node_uu` | AD_WF_Node_UU | character varying(36) |  |  |  | AD_WF_Node_UU; default `NULL::character varying` |
| `ad_ctxhelp_id` | Context Help | numeric(10,0) | → [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  | Context Help; default `NULL::numeric` |
| `ad_infowindow_id` | Info Window | numeric(10,0) | → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  | Info and search/select Window; default `NULL::numeric` |
| `isattacheddocumenttoemail` | Attached Document | character(1) |  | yes | `Y` yes, `N` no | Attached document to Email; named like personal data (email) but a yes/no flag; default `'Y'::bpchar` |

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

## Codes

The values the application's code names for 9 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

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
| `DYNPRIORITYUNIT` | `D` | Day |
| `DYNPRIORITYUNIT` | `H` | Hour |
| `DYNPRIORITYUNIT` | `M` | Minute |
| `EMAILRECIPIENT` | `B` | Document Business Partner |
| `EMAILRECIPIENT` | `D` | Document Owner |
| `EMAILRECIPIENT` | `R` | WF Responsible |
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

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 8 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read, update |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |
| component | `org.adempiere.pipo.handlers` | read |
| component | `org.adempiere.server` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_wf_node.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
