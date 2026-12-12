---
title: "K_INDEX"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e319aa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# K_INDEX

Area [K](../../../source/data-model/k/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `k_index_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `keyword` | character varying(255) |  | yes |  |
| `excerpt` | character varying(2000) |  |  |  |
| `ad_table_id` | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  |
| `record_id` | numeric(10,0) |  | yes |  |
| `sourceupdated` | timestamp without time zone |  | yes | default `now()` |
| `cm_webproject_id` | numeric(10,0) | → [CM_WEBPROJECT](../../../source/data-model/cm/cm_webproject.md) |  |  |
| `r_requesttype_id` | numeric(10,0) | → [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) |  |  |
| `c_doctype_id` | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `k_index_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `k_index.k_index_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | k_index.ad_table_id → ad_table.ad_table_id | CASCADE |
| [CM_WEBPROJECT](../../../source/data-model/cm/cm_webproject.md) | k_index.cm_webproject_id → cm_webproject.cm_webproject_id | CASCADE |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | k_index.c_doctype_id → c_doctype.c_doctype_id | CASCADE |
| [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) | k_index.r_requesttype_id → r_requesttype.r_requesttype_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_TABLE ||--o{ K_INDEX : ""
  CM_WEBPROJECT ||--o{ K_INDEX : ""
  C_DOCTYPE ||--o{ K_INDEX : ""
  R_REQUESTTYPE ||--o{ K_INDEX : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Schema history

21 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | KEYWORD | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | K_INDEX_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.k_index.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
