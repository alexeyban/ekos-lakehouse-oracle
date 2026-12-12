---
title: "AD_PACKAGE_EXP_COMMON"
order: 96
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d79fda
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PACKAGE_EXP_COMMON

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

32 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `ad_package_exp_common_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `ad_form_id` | numeric(10,0) | → [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  |
| `ad_impformat_id` | numeric(10,0) | → [AD_IMPFORMAT](../../../source/data-model/ad/ad_impformat.md) |  |  |
| `ad_reportview_id` | numeric(10,0) | → [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) |  |  |
| `ad_table_id` | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_workbench_id` | numeric(10,0) | → [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) |  |  |
| `dbtype` | character varying(22) |  |  |  |
| `processed` | character(1) |  |  |  |
| `name` | character varying(60) |  |  |  |
| `name2` | character varying(60) |  |  |  |
| `line` | numeric |  |  |  |
| `file_directory` | character varying(255) |  |  |  |
| `filename` | character varying(255) |  |  |  |
| `destination_directory` | character varying(255) |  |  |  |
| `description` | character varying(1000) |  |  |  |
| `type` | character varying(10) |  |  |  |
| `target_directory` | character varying(255) |  |  |  |
| `sqlstatement` | character varying(255) |  |  |  |
| `processing` | character(1) |  |  |  |
| `ad_workflow_id` | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `ad_window_id` | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `ad_role_id` | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `ad_process_id` | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `ad_menu_id` | numeric(10,0) | → [AD_MENU](../../../source/data-model/ad/ad_menu.md) |  |  |
| `ad_package_exp_common_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 10 rows).

| table | columns |
|---|---|
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_package_exp_common.ad_form_id → ad_form.ad_form_id |
| [AD_IMPFORMAT](../../../source/data-model/ad/ad_impformat.md) | ad_package_exp_common.ad_impformat_id → ad_impformat.ad_impformat_id |
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_package_exp_common.ad_menu_id → ad_menu.ad_menu_id |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_package_exp_common.ad_process_id → ad_process.ad_process_id |
| [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) | ad_package_exp_common.ad_reportview_id → ad_reportview.ad_reportview_id |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_package_exp_common.ad_role_id → ad_role.ad_role_id |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_package_exp_common.ad_table_id → ad_table.ad_table_id |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_package_exp_common.ad_window_id → ad_window.ad_window_id |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | ad_package_exp_common.ad_workbench_id → ad_workbench.ad_workbench_id |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_package_exp_common.ad_workflow_id → ad_workflow.ad_workflow_id |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_FORM ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_IMPFORMAT ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_MENU ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_PROCESS ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_REPORTVIEW ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_ROLE ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_TABLE ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_WINDOW ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_WORKBENCH ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_WORKFLOW ||--o{ AD_PACKAGE_EXP_COMMON : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

55 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_package_exp_common.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
