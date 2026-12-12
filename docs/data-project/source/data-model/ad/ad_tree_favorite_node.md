---
title: "AD_TREE_FAVORITE_NODE"
order: 210
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.cb31dc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TREE_FAVORITE_NODE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Tree_Favorite_Node`, access level 7 - System - Client - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_menu_id` | Menu | numeric(10,0) | → [AD_MENU](../../../source/data-model/ad/ad_menu.md) |  |  | Identifies a Menu; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_tree_favorite_id` | Favorite Tree | numeric(10,0) | → [AD_TREE_FAVORITE](../../../source/data-model/ad/ad_tree_favorite.md) | yes |  | Favorite Tree |
| `ad_tree_favorite_node_id` | Favorite Node Tree | numeric(10,0) | PK | yes |  | Favorite Node Tree |
| `ad_tree_favorite_node_uu` | Favorite Node Tree | character varying(36) |  |  |  | Favorite Node Tree; default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `iscollapsible` | Collapsible | character(1) |  | yes | `Y` yes, `N` no | Flag to indicate the state of the dashboard panel; default `'Y'::bpchar` |
| `issummary` | Summary Level | character(1) |  | yes | `Y` yes, `N` no | This is a summary entity; default `'N'::bpchar` |
| `name` | Name | character varying(120) |  |  |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `parent_id` | Parent | numeric(10,0) | → [AD_TREE_FAVORITE_NODE](../../../source/data-model/ad/ad_tree_favorite_node.md) |  |  | Parent of Entity; default `NULL::numeric` |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `isfavourite` | Favourite | character(1) |  | yes | `Y` yes, `N` no | This record is a favourite; default `'N'::bpchar` |
| `loginopenseqno` | Login automatic open sequence | numeric(10,0) |  |  |  | Determine the order items will be automatically opened when user logs in; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ad_tree_favorite_node.ad_tree_favorite_node_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tree_favorite_node.ad_tree_favorite_node_iscollapsible_check` | `iscollapsible = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tree_favorite_node.ad_tree_favorite_node_isfavourite_check` | `isfavourite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tree_favorite_node.ad_tree_favorite_node_issummary_check` | `issummary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_tree_favorite_node.ad_menu_id → ad_menu.ad_menu_id | NO ACTION |
| [AD_TREE_FAVORITE](../../../source/data-model/ad/ad_tree_favorite.md) | ad_tree_favorite_node.ad_tree_favorite_id → ad_tree_favorite.ad_tree_favorite_id | NO ACTION |
| [AD_TREE_FAVORITE](../../../source/data-model/ad/ad_tree_favorite.md) | ad_tree_favorite_node.AD_Tree_Favorite_ID → ad_tree_favorite.ad_tree_favorite_id |  |
| [AD_TREE_FAVORITE_NODE](../../../source/data-model/ad/ad_tree_favorite_node.md) | ad_tree_favorite_node.Parent_ID → ad_tree_favorite_node.ad_tree_favorite_node_id |  |
| [AD_TREE_FAVORITE_NODE](../../../source/data-model/ad/ad_tree_favorite_node.md) | ad_tree_favorite_node.parent_id → ad_tree_favorite_node.ad_tree_favorite_node_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_TREE_FAVORITE_NODE](../../../source/data-model/ad/ad_tree_favorite_node.md) | ad_tree_favorite_node.Parent_ID → ad_tree_favorite_node.ad_tree_favorite_node_id |  |
| [AD_TREE_FAVORITE_NODE](../../../source/data-model/ad/ad_tree_favorite_node.md) | ad_tree_favorite_node.parent_id → ad_tree_favorite_node.ad_tree_favorite_node_id | CASCADE |

```mermaid
erDiagram
  AD_MENU ||--o{ AD_TREE_FAVORITE_NODE : ""
  AD_TREE_FAVORITE ||--o{ AD_TREE_FAVORITE_NODE : ""
  AD_TREE_FAVORITE_NODE ||--o{ AD_TREE_FAVORITE_NODE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

12 change(s); the latest:

release: i8.2z (all 12 rows).

tickets: IDEMPIERE-3340 (all 12 rows).

| applied | operation | column |
|---|---|---|
| 2020-10-28T19:00 | `add_column` | IsFavourite |
| 2020-10-28T19:00 | `add_column` | LoginOpenSeqNo |
| 2020-10-28T19:00 | `add_column` | IsFavourite |
| 2020-10-28T19:00 | `add_column` | LoginOpenSeqNo |
| 2017-06-13T12:00 | `add_constraint` |  |
| 2017-06-13T12:00 | `add_constraint` |  |
| 2017-06-13T12:00 | `add_constraint` |  |
| 2017-06-13T12:00 | `create_table` |  |
| 2017-06-13T12:00 | `create_table` |  |
| 2017-06-13T12:00 | `add_constraint` |  |
| 2017-06-13T12:00 | `add_constraint` |  |
| 2017-06-13T12:00 | `add_constraint` |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_tree_favorite_node.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
