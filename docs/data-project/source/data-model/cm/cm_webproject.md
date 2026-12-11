---
title: "CM_WEBPROJECT"
order: 36
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bf3afb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# CM_WEBPROJECT

Area [CM](../../../source/data-model/cm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `cm_webproject_id` | numeric(10,0) | PK | yes |  |  |  |  |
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
| `meta_copyright` | character varying(2000) |  | yes |  |  |  |  |
| `meta_publisher` | character varying(2000) |  | yes |  |  |  |  |
| `meta_robotstag` | character varying(2000) |  | yes |  |  |  |  |
| `meta_author` | character varying(2000) |  | yes |  |  |  |  |
| `meta_content` | character varying(2000) |  | yes |  |  |  |  |
| `ad_treecmc_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_treecms_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_treecmm_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_treecmt_id` | numeric(10,0) |  | yes |  |  |  |  |
| `cm_webproject_uu` | character varying(36) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `cm_webproject.cm_webproject_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_TREE](../../../source/data-model/ad/ad_tree.md) | cm_webproject.ad_treecmc_id → ad_tree.ad_tree_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [CM_AD_CAT](../../../source/data-model/cm/cm_ad_cat.md) | cm_ad_cat.cm_webproject_id → cm_webproject.cm_webproject_id | CASCADE |
| [CM_BROADCASTSERVER](../../../source/data-model/cm/cm_broadcastserver.md) | cm_broadcastserver.cm_webproject_id → cm_webproject.cm_webproject_id | SET NULL |
| [CM_CONTAINER](../../../source/data-model/cm/cm_container.md) | cm_container.cm_webproject_id → cm_webproject.cm_webproject_id | CASCADE |
| [CM_CSTAGE](../../../source/data-model/cm/cm_cstage.md) | cm_cstage.cm_webproject_id → cm_webproject.cm_webproject_id | CASCADE |
| [CM_MEDIA](../../../source/data-model/cm/cm_media.md) | cm_media.cm_webproject_id → cm_webproject.cm_webproject_id | NO ACTION |
| [CM_MEDIA_SERVER](../../../source/data-model/cm/cm_media_server.md) | cm_media_server.cm_webproject_id → cm_webproject.cm_webproject_id | CASCADE |
| [CM_NEWSCHANNEL](../../../source/data-model/cm/cm_newschannel.md) | cm_newschannel.cm_webproject_id → cm_webproject.cm_webproject_id | CASCADE |
| [CM_TEMPLATE](../../../source/data-model/cm/cm_template.md) | cm_template.cm_webproject_id → cm_webproject.cm_webproject_id | CASCADE |
| `CM_WEBACCESSLOG` | cm_webaccesslog.cm_webproject_id → cm_webproject.cm_webproject_id | NO ACTION |
| [CM_WEBPROJECT_DOMAIN](../../../source/data-model/cm/cm_webproject_domain.md) | cm_webproject_domain.cm_webproject_id → cm_webproject.cm_webproject_id | CASCADE |
| [K_INDEX](../../../source/data-model/k/k_index.md) | k_index.cm_webproject_id → cm_webproject.cm_webproject_id | CASCADE |
| [K_INDEXSTOP](../../../source/data-model/k/k_indexstop.md) | k_indexstop.cm_webproject_id → cm_webproject.cm_webproject_id | CASCADE |

```mermaid
erDiagram
  AD_TREE ||--o{ CM_WEBPROJECT : ""
  CM_WEBPROJECT ||--o{ CM_AD_CAT : ""
  CM_WEBPROJECT ||--o{ CM_BROADCASTSERVER : ""
  CM_WEBPROJECT ||--o{ CM_CONTAINER : ""
  CM_WEBPROJECT ||--o{ CM_CSTAGE : ""
  CM_WEBPROJECT ||--o{ CM_MEDIA : ""
  CM_WEBPROJECT ||--o{ CM_MEDIA_SERVER : ""
  CM_WEBPROJECT ||--o{ CM_NEWSCHANNEL : ""
  CM_WEBPROJECT ||--o{ CM_TEMPLATE : ""
  CM_WEBPROJECT ||--o{ CM_WEBACCESSLOG : ""
  CM_WEBPROJECT ||--o{ CM_WEBPROJECT_DOMAIN : ""
  CM_WEBPROJECT ||--o{ K_INDEX : ""
  CM_WEBPROJECT ||--o{ K_INDEXSTOP : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

49 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | META_COPYRIGHT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_8_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.cm_webproject.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
