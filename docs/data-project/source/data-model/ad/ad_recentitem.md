---
title: "AD_RECENTITEM"
order: 136
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.57160d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_RECENTITEM

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_RecentItem`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_recentitem_id` | numeric(10,0) | PK | yes | Recent Item |  |  |  |
| `ad_role_id` | numeric(10,0) |  | yes | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `ad_tab_id` | numeric(10,0) |  |  | Tab | [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `record_id` | numeric(10,0) |  |  | Record ID |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_recentitem_uu` | character varying(36) |  |  | AD_RecentItem_UU |  |  |  |
| `record_uu` | character varying(36) |  |  | Record UUID |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_recentitem.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
