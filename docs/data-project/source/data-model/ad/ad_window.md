---
title: "AD_WINDOW"
order: 247
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.6fb3bc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WINDOW

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Window`, access level 4 - System.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_window_id` | Window | numeric(10,0) | PK | yes |  | Data entry or display window |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `windowtype` | Window Type | character(1) |  |  | `M` Maintain, `Q` Query Only, `S` Single Record, [1 more](#codes) | Type or classification of a Window |
| `issotrx` | Sales Transaction | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Transaction; default `'Y'::bpchar` |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `ad_image_id` | Image | numeric(10,0) | → [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  | Image or Icon |
| `ad_color_id` | System Color | numeric(10,0) | → [AD_COLOR](../../../source/data-model/ad/ad_color.md) |  |  | Color for backgrounds or indicators |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `winheight` | Window Height | numeric(10,0) |  |  |  | Window Height |
| `winwidth` | Window Width | numeric(10,0) |  |  |  | Window Width |
| `isbetafunctionality` | Beta Functionality | character(1) |  | yes | `Y` yes, `N` no | This functionality is considered Beta; default `'N'::bpchar` |
| `ad_window_uu` | AD_Window_UU | character varying(36) |  |  |  | AD_Window_UU; default `NULL::character varying` |
| `titlelogic` | Title Logic | character varying(255) |  |  |  | The result determines the title to be displayed for this window; default `NULL::character varying` |
| `predefinedcontextvariables` | Predefined Context Variables | character varying(4000) |  |  |  | Predefined context variables to inject when opening a menu entry or a window; default `NULL::character varying` |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `WINDOWTYPE` | `M` | Maintain |
| `WINDOWTYPE` | `Q` | Query Only |
| `WINDOWTYPE` | `S` | Single Record |
| `WINDOWTYPE` | `T` | Transaction |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read |
| routine | `ad_window_vt` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_window.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
