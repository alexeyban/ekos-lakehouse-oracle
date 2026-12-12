---
title: "AD_WF_ACTIVITY"
order: 234
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9e31dc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WF_ACTIVITY

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_Activity`, access level 7 - System - Client - Org.

## Columns

25 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_wf_activity_id` | Workflow Activity | numeric(10,0) | PK | yes |  | Workflow Activity |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_wf_process_id` | Workflow Process | numeric(10,0) | → [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | yes |  | Actual Workflow Process Instance |
| `ad_wf_node_id` | Node | numeric(10,0) | → [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | yes |  | Workflow Node (activity), step or process |
| `ad_wf_responsible_id` | Workflow Responsible | numeric(10,0) | → [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) |  |  | Responsible for Workflow Execution |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `wfstate` | Workflow State | character(2) |  | yes | `CA` Aborted, `CC` Completed, `CT` Terminated, [3 more](#codes) | State of the execution of the workflow |
| `ad_message_id` | Message | numeric(10,0) | → [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) |  |  | System Message |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `textmsg` | Text Message | character varying(2000) |  |  |  | Text Message |
| `ad_workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | yes |  | Workflow or combination of tasks |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `record_id` | Record ID | numeric(10,0) |  | yes |  | Direct internal record ID |
| `priority` | Priority | numeric(10,0) |  |  |  | Indicates if this request is of a high, medium or low priority. |
| `endwaittime` | End Wait | timestamp without time zone |  |  |  | End of sleep time |
| `datelastalert` | Last Alert | timestamp without time zone |  |  |  | Date when last alert were sent |
| `dynprioritystart` | Dyn Priority Start | numeric(10,0) |  |  |  | Starting priority before changed dynamically |
| `ad_wf_activity_uu` | AD_WF_Activity_UU | character varying(36) |  |  |  | AD_WF_Activity_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_wf_activity.ad_wf_activity_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_wf_activity.ad_wf_activity_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_wf_activity.ad_message_id → ad_message.ad_message_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_wf_activity.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_wf_activity.ad_user_id → ad_user.ad_user_id | SET NULL |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_activity.ad_wf_node_id → ad_wf_node.ad_wf_node_id | CASCADE |
| [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | ad_wf_activity.ad_wf_process_id → ad_wf_process.ad_wf_process_id | CASCADE |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | ad_wf_activity.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | SET NULL |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_wf_activity.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_NOTE](../../../source/data-model/ad/ad_note.md) | ad_note.ad_wf_activity_id → ad_wf_activity.ad_wf_activity_id | NO ACTION |
| [AD_WF_ACTIVITYAPPROVER](../../../source/data-model/ad/ad_wf_activityapprover.md) | ad_wf_activityapprover.ad_wf_activity_id → ad_wf_activity.ad_wf_activity_id | CASCADE |
| [AD_WF_ACTIVITYRESULT](../../../source/data-model/ad/ad_wf_activityresult.md) | ad_wf_activityresult.ad_wf_activity_id → ad_wf_activity.ad_wf_activity_id | CASCADE |

```mermaid
erDiagram
  AD_MESSAGE ||--o{ AD_WF_ACTIVITY : ""
  AD_TABLE ||--o{ AD_WF_ACTIVITY : ""
  AD_USER ||--o{ AD_WF_ACTIVITY : ""
  AD_WF_ACTIVITY ||--o{ AD_NOTE : ""
  AD_WF_ACTIVITY ||--o{ AD_WF_ACTIVITYAPPROVER : ""
  AD_WF_ACTIVITY ||--o{ AD_WF_ACTIVITYRESULT : ""
  AD_WF_NODE ||--o{ AD_WF_ACTIVITY : ""
  AD_WF_PROCESS ||--o{ AD_WF_ACTIVITY : ""
  AD_WF_RESPONSIBLE ||--o{ AD_WF_ACTIVITY : ""
  AD_WORKFLOW ||--o{ AD_WF_ACTIVITY : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `WFSTATE` | `CA` | Aborted |
| `WFSTATE` | `CC` | Completed |
| `WFSTATE` | `CT` | Terminated |
| `WFSTATE` | `ON` | Not Started |
| `WFSTATE` | `OR` | Running |
| `WFSTATE` | `OS` | Suspended |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.server` | read |
| component | `org.adempiere.ui.zk` | read |

## Schema history

22 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_wf_activity.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
