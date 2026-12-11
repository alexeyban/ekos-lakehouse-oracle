---
title: "AD_TREE_FAVORITE_NODE"
order: 210
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1b22be
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_TREE_FAVORITE_NODE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Tree_Favorite_Node`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_menu_id` | numeric(10,0) |  |  | Menu | [AD_MENU](../../../source/data-model/ad/ad_menu.md) |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_tree_favorite_id` | numeric(10,0) |  | yes | Favorite Tree | [AD_TREE_FAVORITE](../../../source/data-model/ad/ad_tree_favorite.md) |  |  |
| `ad_tree_favorite_node_id` | numeric(10,0) | PK | yes | Favorite Node Tree |  |  |  |
| `ad_tree_favorite_node_uu` | character varying(36) |  |  | Favorite Node Tree |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `iscollapsible` | character(1) |  | yes | Collapsible |  |  |  |
| `issummary` | character(1) |  | yes | Summary Level |  |  |  |
| `name` | character varying(120) |  |  | Name |  |  |  |
| `parent_id` | numeric(10,0) |  |  | Parent | [AD_TREE_FAVORITE_NODE](../../../source/data-model/ad/ad_tree_favorite_node.md) |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `isfavourite` | character(1) |  | yes | Favourite |  |  |  |
| `loginopenseqno` | numeric(10,0) |  |  | Login automatic open sequence |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-10-28T19:00 | i8.2z | `add_column` | IsFavourite | IDEMPIERE-3340 |
| 2020-10-28T19:00 | i8.2z | `add_column` | LoginOpenSeqNo | IDEMPIERE-3340 |
| 2020-10-28T19:00 | i8.2z | `add_column` | IsFavourite | IDEMPIERE-3340 |
| 2020-10-28T19:00 | i8.2z | `add_column` | LoginOpenSeqNo | IDEMPIERE-3340 |
| 2017-06-13T12:00 | i8.2z | `add_constraint` |  | IDEMPIERE-3340 |
| 2017-06-13T12:00 | i8.2z | `add_constraint` |  | IDEMPIERE-3340 |
| 2017-06-13T12:00 | i8.2z | `add_constraint` |  | IDEMPIERE-3340 |
| 2017-06-13T12:00 | i8.2z | `create_table` |  | IDEMPIERE-3340 |
| 2017-06-13T12:00 | i8.2z | `create_table` |  | IDEMPIERE-3340 |
| 2017-06-13T12:00 | i8.2z | `add_constraint` |  | IDEMPIERE-3340 |
| 2017-06-13T12:00 | i8.2z | `add_constraint` |  | IDEMPIERE-3340 |
| 2017-06-13T12:00 | i8.2z | `add_constraint` |  | IDEMPIERE-3340 |

## Notes

<!-- ekos:manual id="table.ad_tree_favorite_node.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
