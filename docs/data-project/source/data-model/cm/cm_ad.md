---
title: "CM_AD"
order: 8
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1c99f8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# CM_AD

Area [CM](../../../source/data-model/cm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `cm_ad_id` | numeric(10,0) | PK | yes |  |  |  |  |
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
| `cm_ad_cat_id` | numeric(10,0) |  | yes |  |  |  |  |
| `cm_media_id` | numeric(10,0) |  | yes |  |  |  |  |
| `targeturl` | character varying(120) |  |  |  |  |  |  |
| `target_frame` | character varying(20) |  | yes |  |  |  |  |
| `actualclick` | numeric(10,0) |  | yes |  |  |  |  |
| `maxclick` | numeric(10,0) |  | yes |  |  |  |  |
| `actualimpression` | numeric(10,0) |  | yes |  |  |  |  |
| `maximpression` | numeric(10,0) |  | yes |  |  |  |  |
| `startimpression` | numeric(10,0) |  | yes |  |  |  |  |
| `startdate` | timestamp without time zone |  | yes |  |  |  |  |
| `enddate` | timestamp without time zone |  |  |  |  |  |  |
| `contenthtml` | character varying(2000) |  |  |  |  |  |  |
| `isadflag` | character(1) |  | yes |  |  |  |  |
| `islogged` | character(1) |  | yes |  |  |  |  |
| `cm_ad_uu` | character varying(36) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `cm_ad.cm_ad_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `cm_ad.cm_ad_isadflag_check` | `isadflag = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `cm_ad.cm_ad_islogged_check` | `islogged = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [CM_AD_CAT](../../../source/data-model/cm/cm_ad_cat.md) | cm_ad.cm_ad_cat_id → cm_ad_cat.cm_ad_cat_id | NO ACTION |
| [CM_MEDIA](../../../source/data-model/cm/cm_media.md) | cm_ad.cm_media_id → cm_media.cm_media_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  CM_AD_CAT ||--o{ CM_AD : ""
  CM_MEDIA ||--o{ CM_AD : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

31 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CONTENTHTML | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CM_AD_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TARGET_FRAME | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.cm_ad.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
