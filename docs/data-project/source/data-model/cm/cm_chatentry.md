---
title: "CM_CHATENTRY"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b098fa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# CM_CHATENTRY

Area [CM](../../../source/data-model/cm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_CM_ChatEntry`, access level 7 - System - Client - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `cm_chatentry_id` | Chat Entry | numeric(10,0) | PK | yes |  | Individual Chat / Discussion Entry |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `cm_chat_id` | Chat | numeric(10,0) | → [CM_CHAT](../../../source/data-model/cm/cm_chat.md) | yes |  | Chat or discussion thread |
| `confidentialtype` | Confidentiality | character(1) |  | yes | `A` Public Information, `C` Partner Confidential, `I` Internal, [1 more](#codes) | Type of Confidentiality |
| `characterdata` | Character Data | text |  |  |  | Long Character Field |
| `cm_chatentryparent_id` | Chat Entry Parent | numeric(10,0) | → [CM_CHATENTRY](../../../source/data-model/cm/cm_chatentry.md) (code) |  |  | Link to direct Parent |
| `cm_chatentrygrandparent_id` | Chat Entry Grandparent | numeric(10,0) | → [CM_CHATENTRY](../../../source/data-model/cm/cm_chatentry.md) |  |  | Link to Grand Parent (root level) |
| `chatentrytype` | Chat Entry Type | character(1) |  | yes | `F` Forum (threaded), `N` Note (flat), `W` Wiki | Type of Chat/Forum Entry |
| `moderatorstatus` | Moderation Status | character(1) |  |  | `N` Not Displayed, `P` Published, `R` To be reviewed, [1 more](#codes) | Status of Moderation |
| `subject` | Subject | character varying(255) |  |  |  | Email Message Subject |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `cm_chatentry_uu` | CM_ChatEntry_UU | character varying(36) |  |  |  | CM_ChatEntry_UU; default `NULL::character varying` |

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

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CHATENTRYTYPE` | `F` | Forum (threaded) |
| `CHATENTRYTYPE` | `N` | Note (flat) |
| `CHATENTRYTYPE` | `W` | Wiki |
| `CONFIDENTIALTYPE` | `A` | Public Information |
| `CONFIDENTIALTYPE` | `C` | Partner Confidential |
| `CONFIDENTIALTYPE` | `I` | Internal |
| `CONFIDENTIALTYPE` | `P` | Private Information |
| `MODERATORSTATUS` | `N` | Not Displayed |
| `MODERATORSTATUS` | `P` | Published |
| `MODERATORSTATUS` | `R` | To be reviewed |
| `MODERATORSTATUS` | `S` | Suspicious |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.cm_chatentry.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
