---
title: "AD_WF_ACTIVITY"
order: 234
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.55c206
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_WF_ACTIVITY

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_Activity`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_wf_activity_id` | numeric(10,0) | PK | yes | Workflow Activity |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_wf_process_id` | numeric(10,0) |  | yes | Workflow Process | [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) |  |  |
| `ad_wf_node_id` | numeric(10,0) |  | yes | Node | [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  |
| `ad_wf_responsible_id` | numeric(10,0) |  |  | Workflow Responsible | [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `wfstate` | character(2) |  | yes | Workflow State |  |  |  |
| `ad_message_id` | numeric(10,0) |  |  | Message | [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `textmsg` | character varying(2000) |  |  | Text Message |  |  |  |
| `ad_workflow_id` | numeric(10,0) |  | yes | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `record_id` | numeric(10,0) |  | yes | Record ID |  |  |  |
| `priority` | numeric(10,0) |  |  | Priority |  |  |  |
| `endwaittime` | timestamp without time zone |  |  | End Wait |  |  |  |
| `datelastalert` | timestamp without time zone |  |  | Last Alert |  |  |  |
| `dynprioritystart` | numeric(10,0) |  |  | Dyn Priority Start |  |  |  |
| `ad_wf_activity_uu` | character varying(36) |  |  | AD_WF_Activity_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.server` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_wf_activity.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
