---
title: "CM_CSTAGE"
order: 22
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e7bace
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# CM_CSTAGE

Area [CM](../../../source/data-model/cm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `cm_cstage_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |  |  |  |
| `isactive` | character(1) |  | yes |  |  |  |  |
| `created` | timestamp without time zone |  | yes |  |  |  |  |
| `createdby` | numeric(10,0) |  | yes |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |
| `name` | character varying(60) |  | yes |  |  |  |  |
| `description` | character varying(2000) |  |  |  |  |  |  |
| `help` | character varying(2000) |  |  |  |  |  |  |
| `cm_webproject_id` | numeric(10,0) |  | yes |  |  |  |  |
| `cm_template_id` | numeric(10,0) |  |  |  |  |  |  |
| `title` | character varying(60) |  |  |  |  |  |  |
| `notice` | character varying(2000) |  |  |  |  |  |  |
| `containertype` | character(1) |  |  |  |  |  |  |
| `containerlinkurl` | character varying(60) |  |  |  |  |  |  |
| `relativeurl` | character varying(120) |  |  |  |  |  |  |
| `priority` | numeric(10,0) |  |  |  |  |  |  |
| `isindexed` | character(1) |  | yes |  |  |  |  |
| `issecure` | character(1) |  | yes |  |  |  |  |
| `meta_robotstag` | character varying(2000) |  |  |  |  |  |  |
| `meta_author` | character varying(2000) |  |  |  |  |  |  |
| `meta_copyright` | character varying(2000) |  |  |  |  |  |  |
| `meta_content` | character varying(2000) |  |  |  |  |  |  |
| `meta_description` | character varying(2000) |  |  |  |  |  |  |
| `meta_keywords` | character varying(2000) |  |  |  |  |  |  |
| `meta_publisher` | character varying(2000) |  |  |  |  |  |  |
| `structurexml` | character varying(2000) |  |  |  |  |  |  |
| `containerxml` | character varying(2000) |  |  |  |  |  |  |
| `cm_cstagelink_id` | numeric(10,0) |  |  |  |  |  |  |
| `ismodified` | character(1) |  | yes |  |  |  |  |
| `processing` | character(1) |  |  |  |  |  |  |
| `issummary` | character(1) |  | yes |  |  |  |  |
| `meta_language` | character(2) |  |  |  |  |  |  |
| `isvalid` | character(1) |  |  |  |  |  |  |
| `cm_cstage_uu` | character varying(36) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `cm_cstage.cm_cstage_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `cm_cstage.cm_cstage_isindexed_check` | `isindexed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `cm_cstage.cm_cstage_issecure_check` | `issecure = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [CM_CSTAGE](../../../source/data-model/cm/cm_cstage.md) | cm_cstage.cm_cstagelink_id → cm_cstage.cm_cstage_id | SET NULL |
| [CM_TEMPLATE](../../../source/data-model/cm/cm_template.md) | cm_cstage.cm_template_id → cm_template.cm_template_id | CASCADE |
| [CM_WEBPROJECT](../../../source/data-model/cm/cm_webproject.md) | cm_cstage.cm_webproject_id → cm_webproject.cm_webproject_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [CM_ACCESSSTAGE](../../../source/data-model/cm/cm_accessstage.md) | cm_accessstage.cm_cstage_id → cm_cstage.cm_cstage_id | CASCADE |
| [CM_CSTAGE](../../../source/data-model/cm/cm_cstage.md) | cm_cstage.cm_cstagelink_id → cm_cstage.cm_cstage_id | SET NULL |
| [CM_CSTAGETTABLE](../../../source/data-model/cm/cm_cstagettable.md) | cm_cstagettable.cm_cstage_id → cm_cstage.cm_cstage_id | CASCADE |
| [CM_CSTAGE_ELEMENT](../../../source/data-model/cm/cm_cstage_element.md) | cm_cstage_element.cm_cstage_id → cm_cstage.cm_cstage_id | CASCADE |
| [CM_CSTAGE_TRL](../../../source/data-model/cm/cm_cstage_trl.md) | cm_cstage_trl.cm_cstage_id → cm_cstage.cm_cstage_id | CASCADE |

```mermaid
erDiagram
  CM_CSTAGE ||--o{ CM_ACCESSSTAGE : ""
  CM_CSTAGE ||--o{ CM_CSTAGE : ""
  CM_CSTAGE ||--o{ CM_CSTAGETTABLE : ""
  CM_CSTAGE ||--o{ CM_CSTAGE_ELEMENT : ""
  CM_CSTAGE ||--o{ CM_CSTAGE_TRL : ""
  CM_TEMPLATE ||--o{ CM_CSTAGE : ""
  CM_WEBPROJECT ||--o{ CM_CSTAGE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Schema history

61 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | META_PUBLISHER | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_14_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_12_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_14_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_7_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.cm_cstage.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
