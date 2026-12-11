---
title: "CM_CHATENTRY"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e4b037
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# CM_CHATENTRY

Area [CM](../../../source/data-model/cm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_CM_ChatEntry`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `cm_chatentry_id` | numeric(10,0) | PK | yes | Chat Entry |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `cm_chat_id` | numeric(10,0) |  | yes | Chat | [CM_CHAT](../../../source/data-model/cm/cm_chat.md) |  |  |
| `confidentialtype` | character(1) |  | yes | Confidentiality |  |  |  |
| `characterdata` | text |  |  | Character Data |  |  |  |
| `cm_chatentryparent_id` | numeric(10,0) |  |  | Chat Entry Parent | [CM_CHATENTRY](../../../source/data-model/cm/cm_chatentry.md) |  |  |
| `cm_chatentrygrandparent_id` | numeric(10,0) |  |  | Chat Entry Grandparent | [CM_CHATENTRY](../../../source/data-model/cm/cm_chatentry.md) |  |  |
| `chatentrytype` | character(1) |  | yes | Chat Entry Type |  |  |  |
| `moderatorstatus` | character(1) |  |  | Moderation Status |  |  |  |
| `subject` | character varying(255) |  |  | Subject |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `cm_chatentry_uu` | character varying(36) |  |  | CM_ChatEntry_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `cm_chatentry.cm_chatentry_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | cm_chatentry.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [CM_CHAT](../../../source/data-model/cm/cm_chat.md) | cm_chatentry.cm_chat_id → cm_chat.cm_chat_id | CASCADE |
| [CM_CHATENTRY](../../../source/data-model/cm/cm_chatentry.md) | cm_chatentry.cm_chatentrygrandparent_id → cm_chatentry.cm_chatentry_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [CM_CHATENTRY](../../../source/data-model/cm/cm_chatentry.md) | cm_chatentry.cm_chatentrygrandparent_id → cm_chatentry.cm_chatentry_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ CM_CHATENTRY : ""
  CM_CHAT ||--o{ CM_CHATENTRY : ""
  CM_CHATENTRY ||--o{ CM_CHATENTRY : ""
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

16 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CM_CHATENTRY_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.CharacterData.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.cm_chatentry.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
