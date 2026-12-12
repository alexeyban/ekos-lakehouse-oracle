---
title: "AD_WF_EVENTAUDIT"
order: 238
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.324cc3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WF_EVENTAUDIT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_EventAudit`, access level 7 - System - Client - Org.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_wf_eventaudit_id` | Workflow Event Audit | numeric(10,0) | PK | yes |  | Workflow Process Activity Event Audit Information |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `eventtype` | Event Type | character(2) |  | yes | `PC` Process Created, `PX` Process Completed, `SC` State Changed | Type of Event |
| `wfstate` | Workflow State | character(2) |  | yes | `CA` Aborted, `CC` Completed, `CT` Terminated, [3 more](#codes) | State of the execution of the workflow |
| `ad_wf_process_id` | Workflow Process | numeric(10,0) | → [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | yes |  | Actual Workflow Process Instance |
| `ad_wf_node_id` | Node | numeric(10,0) | → [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | yes |  | Workflow Node (activity), step or process |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `record_id` | Record ID | numeric(10,0) |  | yes |  | Direct internal record ID |
| `ad_wf_responsible_id` | Workflow Responsible | numeric(10,0) | → [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | yes |  | Responsible for Workflow Execution |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `elapsedtimems` | Elapsed Time ms | numeric |  | yes |  | Elapsed Time in milli seconds |
| `attributename` | Attribute Name | character varying(60) |  |  |  | Name of the Attribute |
| `oldvalue` | Old Value | character varying(2000) |  |  |  | The old file data |
| `newvalue` | New Value | character varying(2000) |  |  |  | New field value |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `textmsg` | Text Message | character varying(2000) |  |  |  | Text Message |
| `ad_wf_eventaudit_uu` | AD_WF_EventAudit_UU | character varying(36) |  |  |  | AD_WF_EventAudit_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_wf_eventaudit.ad_wf_eventaudit_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_wf_eventaudit.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_wf_eventaudit.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_eventaudit.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | ad_wf_eventaudit.ad_wf_process_id → ad_wf_process.ad_wf_process_id | NO ACTION |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | ad_wf_eventaudit.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_TABLE ||--o{ AD_WF_EVENTAUDIT : ""
  AD_USER ||--o{ AD_WF_EVENTAUDIT : ""
  AD_WF_NODE ||--o{ AD_WF_EVENTAUDIT : ""
  AD_WF_PROCESS ||--o{ AD_WF_EVENTAUDIT : ""
  AD_WF_RESPONSIBLE ||--o{ AD_WF_EVENTAUDIT : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `EVENTTYPE` | `PC` | Process Created |
| `EVENTTYPE` | `PX` | Process Completed |
| `EVENTTYPE` | `SC` | State Changed |
| `WFSTATE` | `CA` | Aborted |
| `WFSTATE` | `CC` | Completed |
| `WFSTATE` | `CT` | Terminated |
| `WFSTATE` | `ON` | Not Started |
| `WFSTATE` | `OR` | Running |
| `WFSTATE` | `OS` | Suspended |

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
| component | `org.adempiere.base` | read |  |  |

## Schema history

30 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_wf_eventaudit.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
