---
title: "AD_MENU"
order: 83
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.528f85
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_MENU

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Menu`, access level 4 - System.

## Columns

25 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_menu_id` | Menu | numeric(10,0) | PK | yes |  | Identifies a Menu |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `issummary` | Summary Level | character(1) |  | yes | `Y` yes, `N` no | This is a summary entity; default `'N'::bpchar` |
| `issotrx` | Sales Transaction | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Transaction; default `'Y'::bpchar` |
| `isreadonly` | Read Only | character(1) |  | yes | `Y` yes, `N` no | Field is read only; default `'N'::bpchar` |
| `action` | Action | character(1) |  |  | `B` Workbench, `D` Detail, `F` WorkFlow, [6 more](#codes) | Indicates the Action to be performed |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window |
| `ad_workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  | Workflow or combination of tasks |
| `ad_task_id` | OS Task | numeric(10,0) | → [AD_TASK](../../../source/data-model/ad/ad_task.md) |  |  | Operation System Task |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report |
| `ad_form_id` | Special Form | numeric(10,0) | → [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  | Special Form |
| `ad_workbench_id` |  | numeric(10,0) | → [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) |  |  |  |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `iscentrallymaintained` | Centrally maintained | character(1) |  |  | `Y` yes, `N` no | Information maintained in System Element table; default `'Y'::bpchar` |
| `ad_menu_uu` | AD_Menu_UU | character varying(36) |  |  |  | AD_Menu_UU; default `NULL::character varying` |
| `ad_infowindow_id` | Info Window | numeric(10,0) | → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  | Info and search/select Window; default `NULL::numeric` |
| `predefinedcontextvariables` | Predefined Context Variables | character varying(4000) |  |  |  | Predefined context variables to inject when opening a menu entry or a window; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_menu.ad_menu_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_menu.ad_menu_iscentrallymaintained_check` | `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_menu.ad_menu_isreadonly_check` | `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_menu.ad_menu_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 10 rows).

| table | columns |
|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_menu.ad_client_id → ad_client.ad_client_id |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_menu.entitytype → ad_entitytype.entitytype |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_menu.ad_form_id → ad_form.ad_form_id |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_menu.ad_infowindow_id → ad_infowindow.ad_infowindow_id |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_menu.ad_org_id → ad_org.ad_org_id |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_menu.ad_process_id → ad_process.ad_process_id |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | ad_menu.ad_task_id → ad_task.ad_task_id |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_menu.ad_window_id → ad_window.ad_window_id |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | ad_menu.ad_workbench_id → ad_workbench.ad_workbench_id |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_menu.ad_workflow_id → ad_workflow.ad_workflow_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_MENU_TRL](../../../source/data-model/ad/ad_menu_trl.md) | ad_menu_trl.ad_menu_id → ad_menu.ad_menu_id | CASCADE |
| [AD_PACKAGE_EXP_COMMON](../../../source/data-model/ad/ad_package_exp_common.md) | ad_package_exp_common.ad_menu_id → ad_menu.ad_menu_id | NO ACTION |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_menu_id → ad_menu.ad_menu_id | NO ACTION |
| [AD_TREE_FAVORITE_NODE](../../../source/data-model/ad/ad_tree_favorite_node.md) | ad_tree_favorite_node.ad_menu_id → ad_menu.ad_menu_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_MENU : ""
  AD_ENTITYTYPE ||--o{ AD_MENU : ""
  AD_FORM ||--o{ AD_MENU : ""
  AD_INFOWINDOW ||--o{ AD_MENU : ""
  AD_MENU ||--o{ AD_MENU_TRL : ""
  AD_MENU ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_MENU ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_MENU ||--o{ AD_TREE_FAVORITE_NODE : ""
  AD_ORG ||--o{ AD_MENU : ""
  AD_PROCESS ||--o{ AD_MENU : ""
  AD_TASK ||--o{ AD_MENU : ""
  AD_WINDOW ||--o{ AD_MENU : ""
  AD_WORKBENCH ||--o{ AD_MENU : ""
  AD_WORKFLOW ||--o{ AD_MENU : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACTION` | `B` | Workbench |
| `ACTION` | `D` | Detail |
| `ACTION` | `F` | WorkFlow |
| `ACTION` | `I` | Info |
| `ACTION` | `P` | Process |
| `ACTION` | `R` | Report |
| `ACTION` | `T` | Task |
| `ACTION` | `W` | Window |
| `ACTION` | `X` | Form |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 12 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base.process` | read, update |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |
| component | `org.adempiere.base` | read |
| component | `org.adempiere.pipo.handlers` | read |
| component | `org.adempiere.ui.zk` | read |

## Schema history

38 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_menu.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
