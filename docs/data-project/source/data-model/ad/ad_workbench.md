---
title: "AD_WORKBENCH"
order: 252
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7c31e0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WORKBENCH

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `ad_workbench_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `name` | character varying(60) |  | yes |  |
| `description` | character varying(255) |  |  |  |
| `help` | character varying(2000) |  |  |  |
| `ad_column_id` | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | yes |  |
| `ad_image_id` | numeric(10,0) | → [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  |
| `ad_color_id` | numeric(10,0) | → [AD_COLOR](../../../source/data-model/ad/ad_color.md) |  |  |
| `entitytype` | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | default `'D'::character varying` |
| `ad_workbench_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_workbench.ad_workbench_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLOR](../../../source/data-model/ad/ad_color.md) | ad_workbench.ad_color_id → ad_color.ad_color_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_workbench.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_workbench.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | ad_workbench.ad_image_id → ad_image.ad_image_id | NO ACTION |

**Declared — referenced by**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_DESKTOPWORKBENCH](../../../source/data-model/ad/ad_desktopworkbench.md) | ad_desktopworkbench.ad_workbench_id → ad_workbench.ad_workbench_id |
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_menu.ad_workbench_id → ad_workbench.ad_workbench_id |
| [AD_PACKAGE_EXP_COMMON](../../../source/data-model/ad/ad_package_exp_common.md) | ad_package_exp_common.ad_workbench_id → ad_workbench.ad_workbench_id |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_workbench_id → ad_workbench.ad_workbench_id |
| [AD_WORKBENCHWINDOW](../../../source/data-model/ad/ad_workbenchwindow.md) | ad_workbenchwindow.ad_workbench_id → ad_workbench.ad_workbench_id |
| [AD_WORKBENCH_TRL](../../../source/data-model/ad/ad_workbench_trl.md) | ad_workbench_trl.ad_workbench_id → ad_workbench.ad_workbench_id |

```mermaid
erDiagram
  AD_COLOR ||--o{ AD_WORKBENCH : ""
  AD_COLUMN ||--o{ AD_WORKBENCH : ""
  AD_ENTITYTYPE ||--o{ AD_WORKBENCH : ""
  AD_IMAGE ||--o{ AD_WORKBENCH : ""
  AD_WORKBENCH ||--o{ AD_DESKTOPWORKBENCH : ""
  AD_WORKBENCH ||--o{ AD_MENU : ""
  AD_WORKBENCH ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_WORKBENCH ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_WORKBENCH ||--o{ AD_WORKBENCHWINDOW : ""
  AD_WORKBENCH ||--o{ AD_WORKBENCH_TRL : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

25 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_workbench.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
