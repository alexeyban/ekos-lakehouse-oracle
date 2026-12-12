---
title: "M_PROMOTIONGROUP"
order: 88
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2d6d33
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PROMOTIONGROUP

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

11 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | required | notes |
|---|---|---|---|
| `ad_client_id` | numeric(10,0) | yes | default `NULL::numeric` |
| `ad_org_id` | numeric(10,0) | yes | default `NULL::numeric` |
| `created` | timestamp without time zone | yes | default `statement_timestamp()` |
| `createdby` | numeric(10,0) | yes |  |
| `description` | character varying(255) |  |  |
| `isactive` | character(1) | yes | default `'Y'::bpchar` |
| `m_promotiongroup_id` | numeric(10,0) | yes |  |
| `name` | character varying(60) | yes |  |
| `updated` | timestamp without time zone | yes | default `statement_timestamp()` |
| `updatedby` | numeric(10,0) | yes |  |
| `m_promotiongroup_uu` | character varying(36) |  | default `NULL::character varying` |

key is given for 1 of 11 rows only: `m_promotiongroup_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `m_promotiongroup.m_promotiongroup_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_PROMOTIONGROUPLINE](../../../source/data-model/m/m_promotiongroupline.md) | m_promotiongroupline.m_promotiongroup_id → m_promotiongroup.m_promotiongroup_id | NO ACTION |
| [M_PROMOTIONLINE](../../../source/data-model/m/m_promotionline.md) | m_promotionline.m_promotiongroup_id → m_promotiongroup.m_promotiongroup_id | NO ACTION |

```mermaid
erDiagram
  M_PROMOTIONGROUP ||--o{ M_PROMOTIONGROUPLINE : ""
  M_PROMOTIONGROUP ||--o{ M_PROMOTIONLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

21 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_PROMOTIONGROUP_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_promotiongroup.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
