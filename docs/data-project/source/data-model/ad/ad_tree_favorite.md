---
title: "AD_TREE_FAVORITE"
order: 209
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.00d9c1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TREE_FAVORITE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Tree_Favorite`, access level 7 - System - Client - Org.

## Columns

10 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `ad_tree_favorite_id` | Favorite Tree | numeric(10,0) | PK | yes | Favorite Tree |
| `ad_tree_favorite_uu` | Favorite Tree | character varying(36) |  |  | Favorite Tree; default `NULL::character varying` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User within the system - Internal or Business Partner Contact |
| `created` | Created | timestamp without time zone |  |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  |  | User who created this records; default `NULL::numeric` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |

values is given for 1 of 10 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_tree_favorite.ad_tree_favorite_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_tree_favorite.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_TREE_FAVORITE_NODE](../../../source/data-model/ad/ad_tree_favorite_node.md) | ad_tree_favorite_node.ad_tree_favorite_id → ad_tree_favorite.ad_tree_favorite_id | NO ACTION |
| [AD_TREE_FAVORITE_NODE](../../../source/data-model/ad/ad_tree_favorite_node.md) | ad_tree_favorite_node.AD_Tree_Favorite_ID → ad_tree_favorite.ad_tree_favorite_id |  |

```mermaid
erDiagram
  AD_TREE_FAVORITE ||--o{ AD_TREE_FAVORITE_NODE : ""
  AD_USER ||--o{ AD_TREE_FAVORITE : ""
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

4 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2017-06-13T12:00 | i8.2z | `create_table` | IDEMPIERE-3340 |
| 2017-06-13T12:00 | i8.2z | `add_constraint` | IDEMPIERE-3340 |
| 2017-06-13T12:00 | i8.2z | `create_table` | IDEMPIERE-3340 |
| 2017-06-13T12:00 | i8.2z | `add_constraint` | IDEMPIERE-3340 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_tree_favorite.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
