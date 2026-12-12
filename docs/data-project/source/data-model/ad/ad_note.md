---
title: "AD_NOTE"
order: 91
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4aa0e5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_NOTE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Note`, access level 7 - System - Client - Org.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_note_id` | Notice | numeric(10,0) | PK | yes |  | System Notice |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `ad_message_id` | Message | numeric(10,0) | → [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | yes |  | System Message |
| `reference` | Reference | character varying(255) |  |  |  | Reference for this record |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  | Database Table information |
| `record_id` | Record ID | numeric(10,0) |  |  |  | Direct internal record ID |
| `processed` | Processed | character(1) |  |  | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `ad_wf_activity_id` | Workflow Activity | numeric(10,0) | → [AD_WF_ACTIVITY](../../../source/data-model/ad/ad_wf_activity.md) |  |  | Workflow Activity |
| `textmsg` | Text Message | character varying(2000) |  |  |  | Text Message |
| `ad_note_uu` | AD_Note_UU | character varying(36) |  |  |  | AD_Note_UU; default `NULL::character varying` |
| `ad_broadcastmessage_id` | Broadcast Message | numeric(10,0) | → [AD_BROADCASTMESSAGE](../../../source/data-model/ad/ad_broadcastmessage.md) |  |  | Broadcast Message; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ad_note.ad_note_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_note.ad_note_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_BROADCASTMESSAGE](../../../source/data-model/ad/ad_broadcastmessage.md) | ad_note.ad_broadcastmessage_id → ad_broadcastmessage.ad_broadcastmessage_id | NO ACTION |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_note.ad_message_id → ad_message.ad_message_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_note.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_note.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WF_ACTIVITY](../../../source/data-model/ad/ad_wf_activity.md) | ad_note.ad_wf_activity_id → ad_wf_activity.ad_wf_activity_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_BROADCASTMESSAGE ||--o{ AD_NOTE : ""
  AD_MESSAGE ||--o{ AD_NOTE : ""
  AD_TABLE ||--o{ AD_NOTE : ""
  AD_USER ||--o{ AD_NOTE : ""
  AD_WF_ACTIVITY ||--o{ AD_NOTE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **purged**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | delete |
| routine | [DBA_Cleanup](../../../source/logic/dba_cleanup.md) | delete |
| component | `org.adempiere.ui.zk` | read |

## Schema history

32 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2022-03-16T13:42 | i9 | `create_index` | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `create_index` | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `create_index` | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `create_index` | IDEMPIERE-5221 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | IDEMPIERE-3862 |

column is given for 1 of 15 rows only: 2020-08-04T01:00 i7.1z (tmp_col_4_tmp).

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_note.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
