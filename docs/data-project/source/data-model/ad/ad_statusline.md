---
title: "AD_STATUSLINE"
order: 170
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.6b806c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_STATUSLINE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_StatusLine`, access level 4 - System.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_statusline_id` | Status Line | numeric(10,0) | PK | yes | Status Line |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `ad_statusline_uu` | AD_StatusLine_UU | character varying(36) |  |  | AD_StatusLine_UU; default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `ad_message_id` | Message | numeric(10,0) | → [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | yes | System Message |
| `sqlstatement` | SQL Expression/Statement | character varying(2000) |  | yes | SQL Expression/Statement |
| `ad_style_id` | Style | numeric(10,0) | → [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  | CSS style for field and label; default `NULL::numeric` |

values is given for 1 of 14 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_statusline.ad_statusline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_statusline.ad_client_id → ad_client.ad_client_id |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_statusline.entitytype → ad_entitytype.entitytype |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_statusline.ad_message_id → ad_message.ad_message_id |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_statusline.ad_org_id → ad_org.ad_org_id |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_statusline.ad_style_id → ad_style.ad_style_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_statusline.createdby → ad_user.ad_user_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | ad_statuslineusedin.AD_StatusLine_ID → ad_statusline.ad_statusline_id |  |
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | ad_statuslineusedin.ad_statusline_id → ad_statusline.ad_statusline_id | NO ACTION |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | pa_dashboardcontent.ad_statusline_id → ad_statusline.ad_statusline_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_STATUSLINE : ""
  AD_ENTITYTYPE ||--o{ AD_STATUSLINE : ""
  AD_MESSAGE ||--o{ AD_STATUSLINE : ""
  AD_ORG ||--o{ AD_STATUSLINE : ""
  AD_STATUSLINE ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_STATUSLINE ||--o{ PA_DASHBOARDCONTENT : ""
  AD_STYLE ||--o{ AD_STATUSLINE : ""
  AD_USER ||--o{ AD_STATUSLINE : ""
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

50 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-11-28T16:54 | iD12 | `add_column` | AD_Style_ID | IDEMPIERE-6321 |
| 2024-11-28T16:54 | iD12 | `add_column` | AD_Style_ID | IDEMPIERE-6321 |
| 2024-11-28T16:54 | iD12 | `add_constraint` |  | IDEMPIERE-6321 |
| 2024-11-28T16:54 | iD12 | `add_constraint` |  | IDEMPIERE-6321 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SQLSTATEMENT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_STATUSLINE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2014-01-12T21:52 | i2.0z | `modify_column` | EntityType | IDEMPIERE-1684 |
| 2014-01-12T21:52 | i2.0z | `modify_column` | EntityType | IDEMPIERE-1684 |
| 2014-01-12T15:25 | i2.0z | `add_constraint` |  | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `add_column` | AD_StatusLine_UU | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `add_column` | EntityType | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `add_column` | IsActive | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `add_constraint` |  | IDEMPIERE-1150 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_statusline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
