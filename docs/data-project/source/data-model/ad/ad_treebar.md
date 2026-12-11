---
title: "AD_TREEBAR"
order: 196
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.237b27
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_TREEBAR

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `?`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_tree_id` | numeric(10,0) | PK | yes | Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_user_id` | numeric(10,0) | PK | yes | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `node_id` | numeric(10,0) | PK | yes | Node |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Client |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_treebar_uu` | character varying(36) |  |  | AD_TreeBar_UU |  |  |  |
| `isfavourite` | character(1) |  | yes | Favourite |  |  |  |
| `loginopenseqno` | numeric(10,0) |  |  | Login automatic open sequence |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_treebar.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
