---
title: "M_BOM"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.26951e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_BOM

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `m_bom_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `m_product_id` | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  |
| `m_changenotice_id` | numeric(10,0) | → [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) |  |  |
| `bomtype` | character(1) |  | yes |  |
| `bomuse` | character(1) |  | yes |  |
| `name` | character varying(60) |  | yes |  |
| `description` | character varying(255) |  |  |  |
| `help` | character varying(2000) |  |  |  |
| `processing` | character(1) |  |  |  |
| `m_bom_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `m_bom.m_bom_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) | m_bom.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_bom.m_product_id → m_product.m_product_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_BOMPRODUCT](../../../source/data-model/m/m_bomproduct.md) | m_bomproduct.m_bom_id → m_bom.m_bom_id | CASCADE |
| [R_GROUP](../../../source/data-model/r/r_group.md) | r_group.m_bom_id → m_bom.m_bom_id | NO ACTION |

```mermaid
erDiagram
  M_BOM ||--o{ M_BOMPRODUCT : ""
  M_BOM ||--o{ R_GROUP : ""
  M_CHANGENOTICE ||--o{ M_BOM : ""
  M_PRODUCT ||--o{ M_BOM : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_bom.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
