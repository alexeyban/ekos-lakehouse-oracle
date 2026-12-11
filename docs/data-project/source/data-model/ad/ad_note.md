---
title: "AD_NOTE"
order: 91
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0406bf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_NOTE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Note`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_note_id` | numeric(10,0) | PK | yes | Notice |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_message_id` | numeric(10,0) |  | yes | Message | [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) |  |  |
| `reference` | character varying(255) |  |  | Reference |  |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `record_id` | numeric(10,0) |  |  | Record ID |  |  |  |
| `processed` | character(1) |  |  | Processed |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `ad_wf_activity_id` | numeric(10,0) |  |  | Workflow Activity | [AD_WF_ACTIVITY](../../../source/data-model/ad/ad_wf_activity.md) |  |  |
| `textmsg` | character varying(2000) |  |  | Text Message |  |  |  |
| `ad_note_uu` | character varying(36) |  |  | AD_Note_UU |  |  |  |
| `ad_broadcastmessage_id` | numeric(10,0) |  |  | Broadcast Message | [AD_BROADCASTMESSAGE](../../../source/data-model/ad/ad_broadcastmessage.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | delete |  |  |
| routine | [DBA_Cleanup](../../../source/logic/dba_cleanup.md) | delete |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

32 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_note.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
