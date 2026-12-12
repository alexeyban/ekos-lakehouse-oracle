---
title: "W_STORE_TRL"
order: 11
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ffe993
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# W_STORE_TRL

Area [W](../../../source/data-model/w/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | required | notes |
|---|---|---|---|
| `w_store_id` | numeric(10,0) | yes |  |
| `ad_language` | character varying(6) | yes |  |
| `ad_client_id` | numeric(10,0) | yes |  |
| `ad_org_id` | numeric(10,0) | yes |  |
| `isactive` | character(1) | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone | yes | default `now()` |
| `createdby` | numeric(10,0) | yes |  |
| `updated` | timestamp without time zone | yes | default `now()` |
| `updatedby` | numeric(10,0) | yes |  |
| `istranslated` | character(1) | yes | default `'N'::bpchar` |
| `webinfo` | character varying(2000) |  |  |
| `webparam1` | character varying(2000) |  |  |
| `webparam2` | character varying(2000) |  |  |
| `webparam3` | character varying(2000) |  |  |
| `webparam4` | character varying(2000) |  |  |
| `webparam5` | character varying(2000) |  |  |
| `webparam6` | character varying(2000) |  |  |
| `emailheader` | character varying(2000) |  | ⚠️ may hold personal data (email) |
| `emailfooter` | character varying(2000) |  | ⚠️ may hold personal data (email) |
| `w_store_trl_uu` | character varying(36) |  | default `NULL::character varying` |

key is given for 2 of 20 rows only: `w_store_id` (PK → [W_STORE](../../../source/data-model/w/w_store.md)); `ad_language` (PK → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md)).

## Check constraints

| name | expression |
|---|---|
| `w_store_trl.w_store_trl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `w_store_trl.w_store_trl_istranslated_check` | `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | w_store_trl.ad_language → ad_language.ad_language | CASCADE |
| [W_STORE](../../../source/data-model/w/w_store.md) | w_store_trl.w_store_id → w_store.w_store_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_LANGUAGE ||--o{ W_STORE_TRL : ""
  W_STORE ||--o{ W_STORE_TRL : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Schema history

37 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | WEBPARAM2 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | WEBPARAM4 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.w_store_trl.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
