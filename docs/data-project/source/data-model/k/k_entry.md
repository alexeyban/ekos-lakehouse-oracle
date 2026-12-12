---
title: "K_ENTRY"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.fbf614
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# K_ENTRY

Area [K](../../../source/data-model/k/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `k_entry_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `name` | character varying(60) |  | yes |  |
| `k_topic_id` | numeric(10,0) | → [K_TOPIC](../../../source/data-model/k/k_topic.md) | yes |  |
| `rating` | numeric(10,0) |  | yes |  |
| `ispublic` | character(1) |  | yes | default `'Y'::bpchar` |
| `keywords` | character varying(255) |  |  |  |
| `k_source_id` | numeric(10,0) | → [K_SOURCE](../../../source/data-model/k/k_source.md) |  |  |
| `descriptionurl` | character varying(120) |  |  |  |
| `validto` | timestamp without time zone |  |  |  |
| `ad_session_id` | numeric(10,0) | → [AD_SESSION](../../../source/data-model/ad/ad_session.md) |  |  |
| `textmsg` | character varying(2000) |  | yes |  |
| `k_entry_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `k_entry.k_entry_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `k_entry.k_entry_ispublic_check` | `ispublic = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_SESSION](../../../source/data-model/ad/ad_session.md) | k_entry.ad_session_id → ad_session.ad_session_id | NO ACTION |
| [K_SOURCE](../../../source/data-model/k/k_source.md) | k_entry.k_source_id → k_source.k_source_id | NO ACTION |
| [K_TOPIC](../../../source/data-model/k/k_topic.md) | k_entry.k_topic_id → k_topic.k_topic_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [K_COMMENT](../../../source/data-model/k/k_comment.md) | k_comment.k_entry_id → k_entry.k_entry_id | NO ACTION |
| [K_ENTRYCATEGORY](../../../source/data-model/k/k_entrycategory.md) | k_entrycategory.k_entry_id → k_entry.k_entry_id | NO ACTION |
| [K_ENTRYRELATED](../../../source/data-model/k/k_entryrelated.md) | k_entryrelated.k_entry_id → k_entry.k_entry_id | NO ACTION |

```mermaid
erDiagram
  AD_SESSION ||--o{ K_ENTRY : ""
  K_ENTRY ||--o{ K_COMMENT : ""
  K_ENTRY ||--o{ K_ENTRYCATEGORY : ""
  K_ENTRY ||--o{ K_ENTRYRELATED : ""
  K_SOURCE ||--o{ K_ENTRY : ""
  K_TOPIC ||--o{ K_ENTRY : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

27 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TEXTMSG | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.k_entry.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
