---
title: "CM_TEMPLATE"
order: 32
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e13f5f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# CM_TEMPLATE

Area [CM](../../../source/data-model/cm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | required | notes |
|---|---|---|---|
| `cm_template_id` | numeric(10,0) | yes |  |
| `ad_client_id` | numeric(10,0) | yes |  |
| `ad_org_id` | numeric(10,0) | yes |  |
| `isactive` | character(1) | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone | yes | default `now()` |
| `createdby` | numeric(10,0) | yes |  |
| `updated` | timestamp without time zone | yes | default `now()` |
| `updatedby` | numeric(10,0) | yes |  |
| `name` | character varying(60) | yes |  |
| `description` | character varying(255) |  |  |
| `help` | character varying(2000) |  |  |
| `cm_webproject_id` | numeric(10,0) |  |  |
| `value` | character varying(40) | yes |  |
| `isinclude` | character(1) | yes | default `'Y'::bpchar` |
| `isusead` | character(1) | yes | default `'Y'::bpchar` |
| `isnews` | character(1) | yes | default `'Y'::bpchar` |
| `elements` | character varying(2000) |  |  |
| `templatexst` | text |  |  |
| `issummary` | character(1) | yes | default `'N'::bpchar` |
| `isvalid` | character(1) | yes | default `'N'::bpchar` |
| `processing` | character(1) |  |  |
| `cm_template_uu` | character varying(36) |  | default `NULL::character varying` |

key is given for 2 of 22 rows only: `cm_template_id` (PK); `cm_webproject_id` (→ [CM_WEBPROJECT](../../../source/data-model/cm/cm_webproject.md)).

## Check constraints

| name | expression |
|---|---|
| `cm_template.cm_template_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `cm_template.cm_template_isinclude_check` | `isinclude = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `cm_template.cm_template_isnews_check` | `isnews = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `cm_template.cm_template_isusead_check` | `isusead = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [CM_WEBPROJECT](../../../source/data-model/cm/cm_webproject.md) | cm_template.cm_webproject_id → cm_webproject.cm_webproject_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [CM_CONTAINER](../../../source/data-model/cm/cm_container.md) | cm_container.cm_template_id → cm_template.cm_template_id | NO ACTION |
| [CM_CSTAGE](../../../source/data-model/cm/cm_cstage.md) | cm_cstage.cm_template_id → cm_template.cm_template_id | CASCADE |
| [CM_TEMPLATETABLE](../../../source/data-model/cm/cm_templatetable.md) | cm_templatetable.cm_template_id → cm_template.cm_template_id | CASCADE |
| [CM_TEMPLATE_AD_CAT](../../../source/data-model/cm/cm_template_ad_cat.md) | cm_template_ad_cat.cm_template_id → cm_template.cm_template_id | CASCADE |

```mermaid
erDiagram
  CM_TEMPLATE ||--o{ CM_CONTAINER : ""
  CM_TEMPLATE ||--o{ CM_CSTAGE : ""
  CM_TEMPLATE ||--o{ CM_TEMPLATETABLE : ""
  CM_TEMPLATE ||--o{ CM_TEMPLATE_AD_CAT : ""
  CM_WEBPROJECT ||--o{ CM_TEMPLATE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

26 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CM_TEMPLATE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.cm_template.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
