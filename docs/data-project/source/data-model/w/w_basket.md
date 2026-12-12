---
title: "W_BASKET"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.83902e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# W_BASKET

Area [W](../../../source/data-model/w/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `w_basket_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `session_id` | character varying(60) |  | yes |  |
| `email` | character varying(60) |  |  | ⚠️ may hold personal data (email) |
| `c_bpartner_id` | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `m_pricelist_id` | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `ad_user_id` | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  |
| `w_basket_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `w_basket.w_basket_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | w_basket.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | w_basket.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | w_basket.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [W_BASKETLINE](../../../source/data-model/w/w_basketline.md) | w_basketline.w_basket_id → w_basket.w_basket_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ W_BASKET : ""
  C_BPARTNER ||--o{ W_BASKET : ""
  M_PRICELIST ||--o{ W_BASKET : ""
  W_BASKET ||--o{ W_BASKETLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SESSION_ID | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | EMAIL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SESSION_ID | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.w_basket.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
