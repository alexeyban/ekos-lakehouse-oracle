---
title: "AD_TREEBAR"
order: 196
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7baf36
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TREEBAR

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `?`, access level 7 - System - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_tree_id` | Tree | numeric(10,0) | PK → [AD_TREE](../../../source/data-model/ad/ad_tree.md) | yes |  | Identifies a Tree |
| `ad_user_id` | User/Contact | numeric(10,0) | PK → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User within the system - Internal or Business Partner Contact |
| `node_id` | Node | numeric(10,0) | PK | yes |  |  |
| `ad_client_id` | Client | numeric(10,0) |  | yes |  | Client/Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within client |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_treebar_uu` | AD_TreeBar_UU | character varying(36) |  |  |  | default `NULL::character varying` |
| `isfavourite` | Favourite | character(1) |  | yes | `Y` yes, `N` no | This record is a favourite; default `'Y'::bpchar` |
| `loginopenseqno` | Login automatic open sequence | numeric(10,0) |  |  |  | Determine the order items will be automatically opened when user logs in; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ad_treebar.ad_treebar_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_treebar.ad_treebar_isfavourite_check` | `isfavourite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_TREE](../../../source/data-model/ad/ad_tree.md) | ad_treebar.ad_tree_id → ad_tree.ad_tree_id | CASCADE |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_treebar.ad_user_id → ad_user.ad_user_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_TREE ||--o{ AD_TREEBAR : ""
  AD_USER ||--o{ AD_TREEBAR : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Schema history

15 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_TREEBAR_UU | IDEMPIERE-3862 |
| 2016-09-09T10:30 | i3.1 | `add_column` | IsFavourite | IDEMPIERE-3000 |
| 2016-09-09T10:30 | i3.1 | `add_column` | LoginOpenSeqNo | IDEMPIERE-3000 |
| 2016-09-09T10:30 | i3.1 | `modify_column` | IsFavourite | IDEMPIERE-3000 |
| 2016-09-09T10:30 | i3.1 | `add_column` | LoginOpenSeqNo | IDEMPIERE-3000 |
| 2016-09-09T10:30 | i3.1 | `add_column` | IsFavourite | IDEMPIERE-3000 |
| 2016-09-09T10:30 | i3.1 | `modify_column` | IsFavourite | IDEMPIERE-3000 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.AD_Menu_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_treebar.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
