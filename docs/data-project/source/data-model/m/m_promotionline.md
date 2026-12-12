---
title: "M_PROMOTIONLINE"
order: 90
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a73b7e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PROMOTIONLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | default `NULL::numeric` |
| `ad_org_id` | numeric(10,0) |  | yes | default `NULL::numeric` |
| `created` | timestamp without time zone |  | yes | default `statement_timestamp()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `ismandatorypl` | character(1) |  | yes | default `'Y'::bpchar` |
| `m_promotiongroup_id` | numeric(10,0) | → [M_PROMOTIONGROUP](../../../source/data-model/m/m_promotiongroup.md) |  |  |
| `m_promotionline_id` | numeric(10,0) | PK | yes |  |
| `m_promotion_id` | numeric(10,0) | → [M_PROMOTION](../../../source/data-model/m/m_promotion.md) | yes |  |
| `minimumamt` | numeric |  |  |  |
| `updated` | timestamp without time zone |  | yes | default `statement_timestamp()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `m_promotionline_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `m_promotionline.m_promotionline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_promotionline.m_promotionline_ismandatorypl_check` | `ismandatorypl = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_PROMOTION](../../../source/data-model/m/m_promotion.md) | m_promotionline.m_promotion_id → m_promotion.m_promotion_id | NO ACTION |
| [M_PROMOTIONGROUP](../../../source/data-model/m/m_promotiongroup.md) | m_promotionline.m_promotiongroup_id → m_promotiongroup.m_promotiongroup_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_PROMOTIONDISTRIBUTION](../../../source/data-model/m/m_promotiondistribution.md) | m_promotiondistribution.m_promotionline_id → m_promotionline.m_promotionline_id | NO ACTION |

```mermaid
erDiagram
  M_PROMOTION ||--o{ M_PROMOTIONLINE : ""
  M_PROMOTIONGROUP ||--o{ M_PROMOTIONLINE : ""
  M_PROMOTIONLINE ||--o{ M_PROMOTIONDISTRIBUTION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_PROMOTIONLINE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_promotionline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
