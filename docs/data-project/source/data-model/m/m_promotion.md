---
title: "M_PROMOTION"
order: 86
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.572c82
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PROMOTION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | default `NULL::numeric` |
| `ad_org_id` | numeric(10,0) |  | yes | default `NULL::numeric` |
| `created` | timestamp without time zone |  | yes | default `statement_timestamp()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `description` | character varying(255) |  |  |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `m_promotion_id` | numeric(10,0) | PK | yes |  |
| `name` | character varying(60) |  | yes |  |
| `promotionpriority` | numeric(10,0) |  | yes | default `0` |
| `updated` | timestamp without time zone |  | yes | default `statement_timestamp()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `c_campaign_id` | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  | default `NULL::numeric` |
| `m_promotion_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `m_promotion.m_promotion_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | m_promotion.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.m_promotion_id → m_promotion.m_promotion_id | NO ACTION |
| [M_PROMOTIONDISTRIBUTION](../../../source/data-model/m/m_promotiondistribution.md) | m_promotiondistribution.m_promotion_id → m_promotion.m_promotion_id | NO ACTION |
| [M_PROMOTIONLINE](../../../source/data-model/m/m_promotionline.md) | m_promotionline.m_promotion_id → m_promotion.m_promotion_id | NO ACTION |
| [M_PROMOTIONPRECONDITION](../../../source/data-model/m/m_promotionprecondition.md) | m_promotionprecondition.m_promotion_id → m_promotion.m_promotion_id | NO ACTION |
| [M_PROMOTIONREWARD](../../../source/data-model/m/m_promotionreward.md) | m_promotionreward.m_promotion_id → m_promotion.m_promotion_id | NO ACTION |

```mermaid
erDiagram
  C_CAMPAIGN ||--o{ M_PROMOTION : ""
  M_PROMOTION ||--o{ C_ORDERLINE : ""
  M_PROMOTION ||--o{ M_PROMOTIONDISTRIBUTION : ""
  M_PROMOTION ||--o{ M_PROMOTIONLINE : ""
  M_PROMOTION ||--o{ M_PROMOTIONPRECONDITION : ""
  M_PROMOTION ||--o{ M_PROMOTIONREWARD : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

23 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_PROMOTION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_promotion.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
