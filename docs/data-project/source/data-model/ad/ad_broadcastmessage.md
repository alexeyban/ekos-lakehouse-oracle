---
title: "AD_BROADCASTMESSAGE"
order: 19
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.07080a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_BROADCASTMESSAGE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_BroadcastMessage`, access level 6 - System - Client.

## Columns

25 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `broadcastfrequency` | Broadcast Frequency | character varying(60) |  | yes | `A` Until Acknowledge, `E` Until Expiration, `J` Just Once, [1 more](#codes) | How Many Times Message Should be Broadcasted; default `NULL::character varying` |
| `broadcastmessage` | Broadcast Message | text |  | yes |  | Broadcast Message |
| `broadcasttype` | Broadcast Type | character varying(32) |  | yes | `I` Immediate, `IL` Immediate + Login, `L` Login | Type of Broadcast; default `NULL::character varying` |
| `expiration` | Expire On | timestamp without time zone |  |  |  | Expire On |
| `logacknowledge` | Log Acknowledge | character(1) |  |  | `Y` yes, `N` no | Want to Log the Acknowledgment of Message?; default `'N'::bpchar` |
| `target` | Target | character varying(60) |  | yes | `C` Client, `E` Everybody, `R` Role, [1 more](#codes) | Target tenant; default `NULL::character varying` |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  | Responsibility Role; default `NULL::numeric` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact; default `NULL::numeric` |
| `testmessage` | Test Message | character(1) |  |  |  | Test broadcast message; default `NULL::bpchar` |
| `publish` | Publish | character(1) |  |  |  | Publish Broadcast Message; default `NULL::bpchar` |
| `expirenow` | Expire Now | character(1) |  |  |  | Expire the broadcast message |
| `ad_broadcastmessage_id` | Broadcast Message | numeric(10,0) | PK | yes |  | Broadcast Message; default `NULL::numeric` |
| `ispublished` | Published | character(1) |  |  | `Y` yes, `N` no | The Topic is published and can be viewed; default `'N'::bpchar` |
| `processed` | Processed | character(1) |  |  | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `expired` | Expired | character(1) |  |  | `Y` yes, `N` no | Expired; default `'N'::bpchar` |
| `ad_broadcastmessage_uu` | AD_BroadcastMessage_UU | character varying(36) |  |  |  | AD_BroadcastMessage_UU; default `NULL::character varying` |
| `notification_client_id` | Notification Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) |  |  | Notification Tenant |
| `title` | Title | character varying(60) |  |  |  | Name this entity is referred to as; default `NULL::character varying` |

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

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `BROADCASTFREQUENCY` | `A` | Until Acknowledge |
| `BROADCASTFREQUENCY` | `E` | Until Expiration |
| `BROADCASTFREQUENCY` | `J` | Just Once |
| `BROADCASTFREQUENCY` | `O` | Until Expiration or Acknowledge |
| `BROADCASTTYPE` | `I` | Immediate |
| `BROADCASTTYPE` | `IL` | Immediate + Login |
| `BROADCASTTYPE` | `L` | Login |
| `TARGET` | `C` | Client |
| `TARGET` | `E` | Everybody |
| `TARGET` | `R` | Role |
| `TARGET` | `U` | User |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_broadcastmessage.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
