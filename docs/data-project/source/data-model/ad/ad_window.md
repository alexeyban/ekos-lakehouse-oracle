---
title: "AD_WINDOW"
order: 247
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9271cc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_WINDOW

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Window`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_window_id` | numeric(10,0) | PK | yes | Window |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `windowtype` | character(1) |  |  | Window Type |  |  |  |
| `issotrx` | character(1) |  | yes | Sales Transaction |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `ad_image_id` | numeric(10,0) |  |  | Image | [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  |
| `ad_color_id` | numeric(10,0) |  |  | System Color | [AD_COLOR](../../../source/data-model/ad/ad_color.md) |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `winheight` | numeric(10,0) |  |  | Window Height |  |  |  |
| `winwidth` | numeric(10,0) |  |  | Window Width |  |  |  |
| `isbetafunctionality` | character(1) |  | yes | Beta Functionality |  |  |  |
| `ad_window_uu` | character varying(36) |  |  | AD_Window_UU |  |  |  |
| `titlelogic` | character varying(255) |  |  | Title Logic |  |  |  |
| `predefinedcontextvariables` | character varying(4000) |  |  | Predefined Context Variables |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_window.ad_window_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_window.ad_window_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_window.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_COLOR](../../../source/data-model/ad/ad_color.md) | ad_window.ad_color_id → ad_color.ad_color_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_window.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | ad_window.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_window.ad_org_id → ad_org.ad_org_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_IMPORTTEMPLATE](../../../source/data-model/ad/ad_importtemplate.md) | ad_importtemplate.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_infowindow.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_ISSUE](../../../source/data-model/ad/ad_issue.md) | ad_issue.ad_window_id → ad_window.ad_window_id | SET NULL |
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_menu.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_PACKAGE_EXP_COMMON](../../../source/data-model/ad/ad_package_exp_common.md) | ad_package_exp_common.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_PREFERENCE](../../../source/data-model/ad/ad_preference.md) | ad_preference.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printformat.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_RECENTITEM](../../../source/data-model/ad/ad_recentitem.md) | ad_recentitem.ad_window_id → ad_window.ad_window_id | CASCADE |
| [AD_REF_TABLE](../../../source/data-model/ad/ad_ref_table.md) | ad_ref_table.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_SEARCHDEFINITION](../../../source/data-model/ad/ad_searchdefinition.md) | ad_searchdefinition.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | ad_statuslineusedin.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab.ad_window_id → ad_window.ad_window_id | CASCADE |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_table.ad_window_id → ad_window.ad_window_id | SET NULL |
| [AD_TOOLBARBUTTONRESTRICT](../../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | ad_toolbarbuttonrestrict.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) | ad_userdef_info.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_USERDEF_WIN](../../../source/data-model/ad/ad_userdef_win.md) | ad_userdef_win.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_USERQUERY](../../../source/data-model/ad/ad_userquery.md) | ad_userquery.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_WINDOW_ACCESS](../../../source/data-model/ad/ad_window_access.md) | ad_window_access.ad_window_id → ad_window.ad_window_id | CASCADE |
| [AD_WINDOW_TRL](../../../source/data-model/ad/ad_window_trl.md) | ad_window_trl.ad_window_id → ad_window.ad_window_id | CASCADE |
| [AD_WORKBENCHWINDOW](../../../source/data-model/ad/ad_workbenchwindow.md) | ad_workbenchwindow.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_ZOOMCONDITION](../../../source/data-model/ad/ad_zoomcondition.md) | ad_zoomcondition.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [ASP_CLIENTEXCEPTION](../../../source/data-model/asp/asp_clientexception.md) | asp_clientexception.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [ASP_WINDOW](../../../source/data-model/asp/asp_window.md) | asp_window.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | pa_dashboardcontent.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) | pa_documentstatus.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.ad_window_id → ad_window.ad_window_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_WINDOW : ""
  AD_COLOR ||--o{ AD_WINDOW : ""
  AD_ENTITYTYPE ||--o{ AD_WINDOW : ""
  AD_IMAGE ||--o{ AD_WINDOW : ""
  AD_ORG ||--o{ AD_WINDOW : ""
  AD_WINDOW ||--o{ AD_IMPORTTEMPLATE : ""
  AD_WINDOW ||--o{ AD_INFOWINDOW : ""
  AD_WINDOW ||--o{ AD_ISSUE : ""
  AD_WINDOW ||--o{ AD_MENU : ""
  AD_WINDOW ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_WINDOW ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_WINDOW ||--o{ AD_PREFERENCE : ""
  AD_WINDOW ||--o{ AD_PRINTFORMAT : ""
  AD_WINDOW ||--o{ AD_RECENTITEM : ""
  AD_WINDOW ||--o{ AD_REF_TABLE : ""
  AD_WINDOW ||--o{ AD_SEARCHDEFINITION : ""
  AD_WINDOW ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_WINDOW ||--o{ AD_TAB : ""
  AD_WINDOW ||--o{ AD_TABLE : ""
  AD_WINDOW ||--o{ AD_TOOLBARBUTTONRESTRICT : ""
  AD_WINDOW ||--o{ AD_USERDEF_INFO : ""
  AD_WINDOW ||--o{ AD_USERDEF_WIN : ""
  AD_WINDOW ||--o{ AD_USERQUERY : ""
  AD_WINDOW ||--o{ AD_WF_NODE : ""
  AD_WINDOW ||--o{ AD_WINDOW_ACCESS : ""
  AD_WINDOW ||--o{ AD_WINDOW_TRL : ""
  AD_WINDOW ||--o{ AD_WORKBENCHWINDOW : ""
  AD_WINDOW ||--o{ AD_ZOOMCONDITION : ""
  AD_WINDOW ||--o{ ASP_CLIENTEXCEPTION : ""
```

4 more neighbour(s) not drawn.

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read |  |  |
| routine | `ad_window_vt` | read |  |  |

## Schema history

35 change(s); the latest:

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
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-02-19T19:22 | i8.2 | `add_column` | PredefinedContextVariables | IDEMPIERE-4713 |
| 2021-02-19T19:22 | i8.2 | `add_column` | PredefinedContextVariables | IDEMPIERE-4713 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TITLELOGIC | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.WindowType.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_window.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
