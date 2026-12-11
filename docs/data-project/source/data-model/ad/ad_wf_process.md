---
title: "AD_WF_PROCESS"
order: 244
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a4b958
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_WF_PROCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_Process`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_wf_process_id` | numeric(10,0) | PK | yes | Workflow Process |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_workflow_id` | numeric(10,0) |  | yes | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `ad_wf_responsible_id` | numeric(10,0) |  | yes | Workflow Responsible | [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `wfstate` | character(2) |  | yes | Workflow State |  |  |  |
| `ad_message_id` | numeric(10,0) |  |  | Message | [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `textmsg` | character varying(2000) |  |  | Text Message |  |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `record_id` | numeric(10,0) |  | yes | Record ID |  |  |  |
| `priority` | numeric(10,0) |  |  | Priority |  |  |  |
| `ad_wf_process_uu` | character varying(36) |  |  | AD_WF_Process_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_wf_process.ad_wf_process_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_wf_process.ad_wf_process_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_wf_process.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_wf_process.ad_message_id → ad_message.ad_message_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_wf_process.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_wf_process.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_wf_process.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | ad_wf_process.ad_wf_process_id → ad_wf_process.ad_wf_process_id | NO ACTION |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | ad_wf_process.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_wf_process.ad_workflow_id → ad_workflow.ad_workflow_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_WF_ACTIVITY](../../../source/data-model/ad/ad_wf_activity.md) | ad_wf_activity.ad_wf_process_id → ad_wf_process.ad_wf_process_id | CASCADE |
| [AD_WF_EVENTAUDIT](../../../source/data-model/ad/ad_wf_eventaudit.md) | ad_wf_eventaudit.ad_wf_process_id → ad_wf_process.ad_wf_process_id | NO ACTION |
| [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | ad_wf_process.ad_wf_process_id → ad_wf_process.ad_wf_process_id | NO ACTION |
| [AD_WF_PROCESSDATA](../../../source/data-model/ad/ad_wf_processdata.md) | ad_wf_processdata.ad_wf_process_id → ad_wf_process.ad_wf_process_id | CASCADE |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_WF_PROCESS : ""
  AD_MESSAGE ||--o{ AD_WF_PROCESS : ""
  AD_ORG ||--o{ AD_WF_PROCESS : ""
  AD_TABLE ||--o{ AD_WF_PROCESS : ""
  AD_USER ||--o{ AD_WF_PROCESS : ""
  AD_WF_PROCESS ||--o{ AD_WF_ACTIVITY : ""
  AD_WF_PROCESS ||--o{ AD_WF_EVENTAUDIT : ""
  AD_WF_PROCESS ||--o{ AD_WF_PROCESS : ""
  AD_WF_PROCESS ||--o{ AD_WF_PROCESSDATA : ""
  AD_WF_RESPONSIBLE ||--o{ AD_WF_PROCESS : ""
  AD_WORKFLOW ||--o{ AD_WF_PROCESS : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

24 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_wf_process.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
