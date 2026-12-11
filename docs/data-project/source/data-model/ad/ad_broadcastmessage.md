---
title: "AD_BROADCASTMESSAGE"
order: 19
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2f34f3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_BROADCASTMESSAGE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_BroadcastMessage`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `broadcastfrequency` | character varying(60) |  | yes | Broadcast Frequency |  |  |  |
| `broadcastmessage` | text |  | yes | Broadcast Message |  |  |  |
| `broadcasttype` | character varying(32) |  | yes | Broadcast Type |  |  |  |
| `expiration` | timestamp without time zone |  |  | Expire On |  |  |  |
| `logacknowledge` | character(1) |  |  | Log Acknowledge |  |  |  |
| `target` | character varying(60) |  | yes | Target |  |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `testmessage` | character(1) |  |  | Test Message |  |  |  |
| `publish` | character(1) |  |  | Publish |  |  |  |
| `expirenow` | character(1) |  |  | Expire Now |  |  |  |
| `ad_broadcastmessage_id` | numeric(10,0) | PK | yes | Broadcast Message |  |  |  |
| `ispublished` | character(1) |  |  | Published |  |  |  |
| `processed` | character(1) |  |  | Processed |  |  |  |
| `expired` | character(1) |  |  | Expired |  |  |  |
| `ad_broadcastmessage_uu` | character varying(36) |  |  | AD_BroadcastMessage_UU |  |  |  |
| `notification_client_id` | numeric(10,0) |  |  | Notification Tenant |  |  |  |
| `title` | character varying(60) |  |  | Title |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_broadcastmessage.ad_broadcastmessage_expired_check` | `expired = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_broadcastmessage.ad_broadcastmessage_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_broadcastmessage.ad_broadcastmessage_ispublished_check` | `ispublished = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_broadcastmessage.ad_broadcastmessage_logacknowledge_check` | `logacknowledge = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_broadcastmessage.ad_broadcastmessage_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_broadcastmessage.notification_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_broadcastmessage.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_broadcastmessage.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_BROADCASTMESSAGE_TRL](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | ad_broadcastmessage_trl.ad_broadcastmessage_id → ad_broadcastmessage.ad_broadcastmessage_id | CASCADE |
| [AD_NOTE](../../../source/data-model/ad/ad_note.md) | ad_note.ad_broadcastmessage_id → ad_broadcastmessage.ad_broadcastmessage_id | NO ACTION |

```mermaid
erDiagram
  AD_BROADCASTMESSAGE ||--o{ AD_BROADCASTMESSAGE_TRL : ""
  AD_BROADCASTMESSAGE ||--o{ AD_NOTE : ""
  AD_CLIENT ||--o{ AD_BROADCASTMESSAGE : ""
  AD_ROLE ||--o{ AD_BROADCASTMESSAGE : ""
  AD_USER ||--o{ AD_BROADCASTMESSAGE : ""
```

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

58 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-09-11T13:58 | iD11 | `modify_column` | BroadcastMessage | IDEMPIERE-5852 |
| 2023-09-11T13:58 | iD11 | `add_column` | Tmp_BroadcastMessage_ToRename | IDEMPIERE-5852 |
| 2023-09-11T13:58 | iD11 | `rename_column` | Tmp_BroadcastMessage_ToRename | IDEMPIERE-5852 |
| 2023-09-11T13:58 | iD11 | `drop_column` | BroadcastMessage | IDEMPIERE-5852 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-01-12T16:30 | i9 | `add_column` | Title | IDEMPIERE-5152 |
| 2022-01-12T16:30 | i9 | `add_column` | Title | IDEMPIERE-5152 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TARGET | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | BROADCASTFREQUENCY | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TARGET | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | BROADCASTMESSAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TARGET | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_broadcastmessage.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
