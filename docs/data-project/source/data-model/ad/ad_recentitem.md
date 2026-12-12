---
title: "AD_RECENTITEM"
order: 136
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2094b7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_RECENTITEM

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_RecentItem`, access level 7 - System - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `ad_recentitem_id` | Recent Item | numeric(10,0) | PK | yes | Recent Item |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) | yes | Responsibility Role |
| `ad_tab_id` | Tab | numeric(10,0) | → [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  | Tab within a Window |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes | Database Table information |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | User within the system - Internal or Business Partner Contact |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  | Data entry or display window |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `record_id` | Record ID | numeric(10,0) |  |  | Direct internal record ID |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `ad_recentitem_uu` | AD_RecentItem_UU | character varying(36) |  |  | AD_RecentItem_UU; default `NULL::character varying` |
| `record_uu` | Record UUID | character varying(36) |  |  | Record UUID; default `NULL::character varying` |

values is given for 1 of 16 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_recentitem.ad_recentitem_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_recentitem.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_recentitem.ad_tab_id → ad_tab.ad_tab_id | CASCADE |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_recentitem.ad_table_id → ad_table.ad_table_id | CASCADE |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_recentitem.ad_user_id → ad_user.ad_user_id | CASCADE |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_recentitem.ad_window_id → ad_window.ad_window_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ROLE ||--o{ AD_RECENTITEM : ""
  AD_TAB ||--o{ AD_RECENTITEM : ""
  AD_TABLE ||--o{ AD_RECENTITEM : ""
  AD_USER ||--o{ AD_RECENTITEM : ""
  AD_WINDOW ||--o{ AD_RECENTITEM : ""
```

## How it changes

- updates: **raw_sql_sets_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 10 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update, delete |  |  |

## Schema history

55 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-05-23T16:09 | iD11 | `create_index` |  | IDEMPIERE-5567 |
| 2023-05-23T16:09 | iD11 | `add_column` | Record_UU | IDEMPIERE-5567 |
| 2023-05-23T16:09 | iD11 | `create_index` |  | IDEMPIERE-5567 |
| 2023-05-23T16:09 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-23T16:09 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-23T16:09 | iD11 | `add_column` | Record_UU | IDEMPIERE-5567 |
| 2023-05-23T16:09 | iD11 | `create_index` |  | IDEMPIERE-5567 |
| 2023-05-23T16:09 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-23T16:09 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-23T16:09 | iD11 | `create_index` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_recentitem.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
