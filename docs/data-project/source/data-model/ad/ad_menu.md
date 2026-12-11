---
title: "AD_MENU"
order: 83
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d52c8c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_MENU

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Menu`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_menu_id` | numeric(10,0) | PK | yes | Menu |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `issummary` | character(1) |  | yes | Summary Level |  |  |  |
| `issotrx` | character(1) |  | yes | Sales Transaction |  |  |  |
| `isreadonly` | character(1) |  | yes | Read Only |  |  |  |
| `action` | character(1) |  |  | Action |  |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `ad_workflow_id` | numeric(10,0) |  |  | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `ad_task_id` | numeric(10,0) |  |  | OS Task | [AD_TASK](../../../source/data-model/ad/ad_task.md) |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `ad_form_id` | numeric(10,0) |  |  | Special Form | [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  |
| `ad_workbench_id` | numeric(10,0) |  |  |  |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `iscentrallymaintained` | character(1) |  |  | Centrally maintained |  |  |  |
| `ad_menu_uu` | character varying(36) |  |  | AD_Menu_UU |  |  |  |
| `ad_infowindow_id` | numeric(10,0) |  |  | Info Window | [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  |
| `predefinedcontextvariables` | character varying(4000) |  |  | Predefined Context Variables |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_menu.ad_menu_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_menu.ad_menu_iscentrallymaintained_check` | `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_menu.ad_menu_isreadonly_check` | `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_menu.ad_menu_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_menu.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_menu.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_menu.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_menu.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_menu.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_menu.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | ad_menu.ad_task_id → ad_task.ad_task_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_menu.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | ad_menu.ad_workbench_id → ad_workbench.ad_workbench_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_menu.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 12 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, update |  |  |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |  |  |
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

38 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_menu.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
