---
title: "CM_CHAT"
order: 11
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.bca065
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# CM_CHAT

Area [CM](../../../source/data-model/cm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_CM_Chat`, access level 7 - System - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `cm_chat_id` | Chat | numeric(10,0) | PK | yes |  | Chat or discussion thread |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `description` | Description | character varying(255) |  | yes |  | Optional short description of the record |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `record_id` | Record ID | numeric(10,0) |  |  |  | Direct internal record ID |
| `confidentialtype` | Confidentiality | character(1) |  | yes | `A` Public Information, `C` Partner Confidential, `I` Internal, [1 more](#codes) | Type of Confidentiality |
| `cm_chattype_id` | Chat Type | numeric(10,0) | → [CM_CHATTYPE](../../../source/data-model/cm/cm_chattype.md) |  |  | Type of discussion / chat |
| `moderationtype` | Moderation Type | character(1) |  |  | `A` After Publishing, `B` Before Publishing, `N` Not moderated | Type of moderation |
| `cm_chat_uu` | CM_Chat_UU | character varying(36) |  |  |  | CM_Chat_UU; default `NULL::character varying` |
| `record_uu` | Record UUID | character varying(36) |  |  |  | Record UUID; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `cm_chat.cm_chat_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | cm_chat.ad_table_id → ad_table.ad_table_id | CASCADE |
| [CM_CHATTYPE](../../../source/data-model/cm/cm_chattype.md) | cm_chat.cm_chattype_id → cm_chattype.cm_chattype_id | SET NULL |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [CM_CHATENTRY](../../../source/data-model/cm/cm_chatentry.md) | cm_chatentry.cm_chat_id → cm_chat.cm_chat_id | CASCADE |
| [CM_CHATUPDATE](../../../source/data-model/cm/cm_chatupdate.md) | cm_chatupdate.cm_chat_id → cm_chat.cm_chat_id | CASCADE |

```mermaid
erDiagram
  AD_TABLE ||--o{ CM_CHAT : ""
  CM_CHAT ||--o{ CM_CHATENTRY : ""
  CM_CHAT ||--o{ CM_CHATUPDATE : ""
  CM_CHATTYPE ||--o{ CM_CHAT : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CONFIDENTIALTYPE` | `A` | Public Information |
| `CONFIDENTIALTYPE` | `C` | Partner Confidential |
| `CONFIDENTIALTYPE` | `I` | Internal |
| `CONFIDENTIALTYPE` | `P` | Private Information |
| `MODERATIONTYPE` | `A` | After Publishing |
| `MODERATIONTYPE` | `B` | Before Publishing |
| `MODERATIONTYPE` | `N` | Not moderated |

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

26 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-04-28T23:41 | iD12 | `create_index` |  | IDEMPIERE-6983 |
| 2026-04-28T23:41 | iD12 | `create_index` |  | IDEMPIERE-6983 |
| 2023-05-29T13:32 | iD11 | `create_index` |  | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `add_column` | Record_UU | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `create_index` |  | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `add_column` | Record_UU | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.cm_chat.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
