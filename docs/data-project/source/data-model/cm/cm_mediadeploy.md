---
title: "CM_MEDIADEPLOY"
order: 28
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.152054
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# CM_MEDIADEPLOY

Area [CM](../../../source/data-model/cm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `cm_mediadeploy_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `cm_media_server_id` | numeric(10,0) | → [CM_MEDIA_SERVER](../../../source/data-model/cm/cm_media_server.md) | yes |  |
| `cm_media_id` | numeric(10,0) | → [CM_MEDIA](../../../source/data-model/cm/cm_media.md) | yes |  |
| `isdeployed` | character(1) |  | yes | default `'N'::bpchar` |
| `lastsynchronized` | timestamp without time zone |  |  |  |
| `description` | character varying(255) |  |  |  |
| `cm_mediadeploy_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `cm_mediadeploy.cm_mediadeploy_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `cm_mediadeploy.cm_mediadeploy_isdeployed_check` | `isdeployed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [CM_MEDIA](../../../source/data-model/cm/cm_media.md) | cm_mediadeploy.cm_media_id → cm_media.cm_media_id | CASCADE |
| [CM_MEDIA_SERVER](../../../source/data-model/cm/cm_media_server.md) | cm_mediadeploy.cm_media_server_id → cm_media_server.cm_media_server_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  CM_MEDIA ||--o{ CM_MEDIADEPLOY : ""
  CM_MEDIA_SERVER ||--o{ CM_MEDIADEPLOY : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Schema history

12 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CM_MEDIADEPLOY_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.cm_mediadeploy.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
