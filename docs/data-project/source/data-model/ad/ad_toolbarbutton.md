---
title: "AD_TOOLBARBUTTON"
order: 193
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.bb2e11
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TOOLBARBUTTON

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ToolBarButton`, access level 4 - System.

## Columns

28 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `actionclassname` | Service Component Name | character varying(255) |  |  |  | The service component name that implements the interface for toolbar actions; ⚠️ may hold personal data (national id); default `NULL::character varying` |
| `actionname` | Action Name | character varying(60) |  |  |  | Action name on the toolbar; default `NULL::character varying` |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_toolbarbutton_id` | ToolBar Button | numeric(10,0) | PK | yes |  | ToolBar Button |
| `classname` |  | character varying(255) |  |  |  | ⚠️ may hold personal data (national id) |
| `componentname` | Component Name | character varying(255) |  | yes |  | Component Name |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `iscustomization` | Customization | character(1) |  | yes | `Y` yes, `N` no | The change is a customization of the data dictionary and can be applied after Migration; default `'N'::bpchar` |
| `keystroke_keycode` | Key Code | numeric(10,0) |  |  |  | Key Code for shortcuts; default `NULL::numeric` |
| `keystroke_modifiers` | Keystroke Modifiers | numeric(10,0) |  |  |  | Keystroke Modifiers for shortcuts; default `NULL::numeric` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_toolbarbutton_uu` | AD_ToolBarButton_UU | character varying(36) |  |  |  | AD_ToolBarButton_UU; default `NULL::character varying` |
| `action` | Action | character(1) |  | yes | `B` Workbench, `D` Detail, `F` WorkFlow, [6 more](#codes) | Indicates the Action to be performed; default `'W'::bpchar` |
| `ad_tab_id` | Tab | numeric(10,0) | → [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  | Tab within a Window; default `NULL::numeric` |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report; default `NULL::numeric` |
| `displaylogic` | Display Logic | character varying(2000) |  |  |  | If the Field is displayed, the result determines if the field is actually displayed; default `NULL::character varying` |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first; default `NULL::numeric` |
| `isadvancedbutton` | Advanced Button | character(1) |  | yes | `Y` yes, `N` no | This Button contains advanced Functionality; default `'N'::bpchar` |
| `isaddseparator` | Add Separator | character(1) |  | yes | `Y` yes, `N` no | Add Separator; default `'N'::bpchar` |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `isshowmore` | Group in show more | character(1) |  |  | `Y` yes, `N` no | Group in show more; default `'N'::bpchar` |
| `readonlylogic` | Read Only Logic | character varying(2000) |  |  |  | Logic to determine if field is read only (applies only when field is read-write); default `NULL::character varying` |
| `pressedlogic` | Pressed Logic | character varying(2000) |  |  |  | Pressed Logic; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_toolbarbutton.ad_toolbarbutton_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_toolbarbutton.ad_toolbarbutton_isaddseparator_check` | `isaddseparator = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_toolbarbutton.ad_toolbarbutton_isadvancedbutton_check` | `isadvancedbutton = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_toolbarbutton.ad_toolbarbutton_iscustomization_check` | `iscustomization = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_toolbarbutton.ad_toolbarbutton_isshowmore_check` | `isshowmore = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_toolbarbutton.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_toolbarbutton.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_toolbarbutton.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_TOOLBARBUTTONRESTRICT](../../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | ad_toolbarbuttonrestrict.ad_toolbarbutton_id → ad_toolbarbutton.ad_toolbarbutton_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_TOOLBARBUTTON : ""
  AD_PROCESS ||--o{ AD_TOOLBARBUTTON : ""
  AD_TAB ||--o{ AD_TOOLBARBUTTON : ""
  AD_TOOLBARBUTTON ||--o{ AD_TOOLBARBUTTONRESTRICT : ""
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

## Schema history

58 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-11-09T10:00 | iD10 | `add_column` | ReadOnlyLogic | IDEMPIERE-3334 |
| 2022-11-09T10:00 | iD10 | `add_column` | ReadOnlyLogic | IDEMPIERE-3334 |
| 2022-11-09T10:00 | iD10 | `add_column` | PressedLogic | IDEMPIERE-3334 |
| 2022-11-09T10:00 | iD10 | `add_column` | PressedLogic | IDEMPIERE-3334 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_TOOLBARBUTTON_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ACTIONCLASSNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_toolbarbutton.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
