---
title: "W_ADVERTISEMENT"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8e03f5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# W_ADVERTISEMENT

Area [W](../../../source/data-model/w/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `w_advertisement_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |  |  |  |
| `isactive` | character(1) |  | yes |  |  |  |  |
| `created` | timestamp without time zone |  | yes |  |  |  |  |
| `createdby` | numeric(10,0) |  | yes |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |
| `name` | character varying(60) |  | yes |  |  |  |  |
| `description` | character varying(255) |  |  |  |  |  |  |
| `help` | character varying(2000) |  |  |  |  |  |  |
| `isselfservice` | character(1) |  | yes |  |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  |  |  |  |  |
| `w_clickcount_id` | numeric(10,0) |  |  |  |  |  |  |
| `w_countercount_id` | numeric(10,0) |  |  |  |  |  |  |
| `validfrom` | timestamp without time zone |  |  |  |  |  |  |
| `validto` | timestamp without time zone |  |  |  |  |  |  |
| `imageurl` | character varying(120) |  |  |  |  |  |  |
| `adtext` | character varying(2000) |  |  |  |  |  |  |
| `webparam1` | character varying(2000) |  |  |  |  |  |  |
| `webparam2` | character varying(2000) |  |  |  |  |  |  |
| `webparam3` | character varying(2000) |  |  |  |  |  |  |
| `webparam4` | character varying(2000) |  |  |  |  |  |  |
| `publishstatus` | character(1) |  | yes |  |  |  |  |
| `version` | numeric(10,0) |  |  |  |  |  |  |
| `processing` | character(1) |  |  |  |  |  |  |
| `w_advertisement_uu` | character varying(36) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | w_advertisement.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | w_advertisement.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [W_CLICKCOUNT](../../../source/data-model/w/w_clickcount.md) | w_advertisement.w_clickcount_id → w_clickcount.w_clickcount_id | NO ACTION |
| [W_COUNTERCOUNT](../../../source/data-model/w/w_countercount.md) | w_advertisement.w_countercount_id → w_countercount.w_countercount_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_USER ||--o{ W_ADVERTISEMENT : ""
  C_BPARTNER ||--o{ W_ADVERTISEMENT : ""
  W_CLICKCOUNT ||--o{ W_ADVERTISEMENT : ""
  W_COUNTERCOUNT ||--o{ W_ADVERTISEMENT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

42 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | WEBPARAM4 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.w_advertisement.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
