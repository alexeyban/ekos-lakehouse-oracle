---
title: "CM_MEDIA"
order: 27
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5ae29f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# CM_MEDIA

Area [CM](../../../source/data-model/cm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `cm_media_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `mediatype` | character(3) |  |  |  |
| `name` | character varying(60) |  | yes |  |
| `description` | character varying(255) |  |  |  |
| `help` | character varying(2000) |  |  |  |
| `issummary` | character(1) |  | yes | default `'N'::bpchar` |
| `cm_webproject_id` | numeric(10,0) | → [CM_WEBPROJECT](../../../source/data-model/cm/cm_webproject.md) | yes |  |
| `ad_image_id` | numeric(10,0) | → [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  |
| `contenttext` | text |  |  |  |
| `directdeploy` | character(1) |  |  |  |
| `cm_media_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `cm_media.cm_media_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | cm_media.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [CM_WEBPROJECT](../../../source/data-model/cm/cm_webproject.md) | cm_media.cm_webproject_id → cm_webproject.cm_webproject_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [CM_ACCESSMEDIA](../../../source/data-model/cm/cm_accessmedia.md) | cm_accessmedia.cm_media_id → cm_media.cm_media_id | CASCADE |
| [CM_AD](../../../source/data-model/cm/cm_ad.md) | cm_ad.cm_media_id → cm_media.cm_media_id | NO ACTION |
| [CM_MEDIADEPLOY](../../../source/data-model/cm/cm_mediadeploy.md) | cm_mediadeploy.cm_media_id → cm_media.cm_media_id | CASCADE |
| `CM_WEBACCESSLOG` | cm_webaccesslog.cm_media_id → cm_media.cm_media_id | NO ACTION |

```mermaid
erDiagram
  AD_IMAGE ||--o{ CM_MEDIA : ""
  CM_MEDIA ||--o{ CM_ACCESSMEDIA : ""
  CM_MEDIA ||--o{ CM_AD : ""
  CM_MEDIA ||--o{ CM_MEDIADEPLOY : ""
  CM_MEDIA ||--o{ CM_WEBACCESSLOG : ""
  CM_WEBPROJECT ||--o{ CM_MEDIA : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.cm_media.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
