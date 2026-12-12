---
title: "AD_TOOLBARBUTTONRESTRICT"
order: 194
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4b5261
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TOOLBARBUTTONRESTRICT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ToolBarButtonRestrict`, access level 6 - System - Client.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `action` | Action | character(1) |  | yes | `B` Workbench, `D` Detail, `F` WorkFlow, [6 more](#codes) | Indicates the Action to be performed |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  | Responsibility Role |
| `ad_toolbarbutton_id` | ToolBar Button | numeric(10,0) | → [AD_TOOLBARBUTTON](../../../source/data-model/ad/ad_toolbarbutton.md) |  |  | ToolBar Button; default `NULL::numeric` |
| `ad_toolbarbuttonrestrict_id` | ToolBar Button Restrict | numeric(10,0) | PK | yes |  | ToolBar Button Restrict |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_toolbarbuttonrestrict_uu` | AD_ToolBarButtonRestrict_UU | character varying(36) |  |  |  | AD_ToolBarButtonRestrict_UU; default `NULL::character varying` |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report; default `NULL::numeric` |
| `isexclude` | Exclude | character(1) |  | yes | `Y` yes, `N` no | Exclude access to the data - if not selected Include access to the data; default `'Y'::bpchar` |
| `ad_tab_id` | Tab | numeric(10,0) | → [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  | Tab within a Window; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ad_toolbarbuttonrestrict.ad_toolbarbuttonrestrict_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_toolbarbuttonrestrict.ad_toolbarbuttonrestrict_isexclude_check` | `isexclude = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_toolbarbuttonrestrict.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_toolbarbuttonrestrict.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_toolbarbuttonrestrict.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_TOOLBARBUTTON](../../../source/data-model/ad/ad_toolbarbutton.md) | ad_toolbarbuttonrestrict.ad_toolbarbutton_id → ad_toolbarbutton.ad_toolbarbutton_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_toolbarbuttonrestrict.ad_window_id → ad_window.ad_window_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_PROCESS ||--o{ AD_TOOLBARBUTTONRESTRICT : ""
  AD_ROLE ||--o{ AD_TOOLBARBUTTONRESTRICT : ""
  AD_TAB ||--o{ AD_TOOLBARBUTTONRESTRICT : ""
  AD_TOOLBARBUTTON ||--o{ AD_TOOLBARBUTTONRESTRICT : ""
  AD_WINDOW ||--o{ AD_TOOLBARBUTTONRESTRICT : ""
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

23 change(s); the latest:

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
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_TOOLBARBUTTONRESTRICT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_toolbarbuttonrestrict.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
