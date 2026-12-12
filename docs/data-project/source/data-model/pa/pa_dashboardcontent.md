---
title: "PA_DASHBOARDCONTENT"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5d2020
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_DASHBOARDCONTENT

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_DashboardContent`, access level 6 - System - Client.

## Columns

33 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `pa_dashboardcontent_id` | Dashboard Content | numeric(10,0) | PK | yes |  | Dashboard Content |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `name` | Name | character varying(120) |  | yes |  | Alphanumeric identifier of the entity |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `html` | HTML | text |  |  |  | HTML |
| `line` | Line No | numeric |  |  |  | Unique line for this document |
| `pa_goal_id` | Goal | numeric(10,0) | → [PA_GOAL](../../../source/data-model/pa/pa_goal.md) |  |  | Performance Goal |
| `columnno` | Column No | numeric(10,0) |  |  |  | Dashboard content column number; default `(1)::numeric` |
| `zulfilepath` | Gadget URI | character varying(255) |  |  |  | URI for Dashboard Gadget |
| `iscollapsible` | Collapsible | character(1) |  | yes | `Y` yes, `N` no | Flag to indicate the state of the dashboard panel; default `'Y'::bpchar` |
| `goaldisplay` | Goal Display | character(1) |  |  | `C` Chart, `G` Gauge Indicator, `T` HTML Table | Type of goal display on dashboard; default `'T'::bpchar` |
| `pa_dashboardcontent_uu` | PA_DashboardContent_UU | character varying(36) |  |  |  | PA_DashboardContent_UU; default `NULL::character varying` |
| `isshowindashboard` | Show in Dashboard | character(1) |  | yes | `Y` yes, `N` no | Show the dashlet in the dashboard; default `'Y'::bpchar` |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report; default `NULL::numeric` |
| `isembedreportcontent` | Embed Report Content | character(1) |  | yes | `Y` yes, `N` no | Embed report content into dashboard; default `'N'::bpchar` |
| `processparameters` | Process Parameters | character varying(2000) |  |  |  | Comma separated process parameter list; default `NULL::character varying` |
| `iscollapsedbydefault` | Collapsed By Default | character(1) |  | yes | `Y` yes, `N` no | Flag to set the initial state of collapsible field group.; default `'N'::bpchar` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact; default `0` |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  | Responsibility Role; default `0` |
| `isshowinlogin` | Show on Login | character(1) |  |  | `Y` yes, `N` no | Show on Login; default `'Y'::bpchar` |
| `ad_chart_id` | Chart | numeric(10,0) | → [AD_CHART](../../../source/data-model/ad/ad_chart.md) |  |  | Chart; default `NULL::numeric` |
| `isshowtitle` | Show Title | character(1) |  | yes | `Y` yes, `N` no | Show Title; default `'Y'::bpchar` |
| `ad_statusline_id` | Status Line | numeric(10,0) | → [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) |  |  | Status Line; default `NULL::numeric` |
| `ismaximizable` | Maximizable | character(1) |  | yes | `Y` yes, `N` no | Maximizable; default `'Y'::bpchar` |
| `ad_printformat_id` | Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  | Data Print Format; default `NULL::numeric` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pa_dashboardcontent.pa_dashboardcontent_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_dashboardcontent.pa_dashboardcontent_iscollapsedbydefault_check` | `iscollapsedbydefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_dashboardcontent.pa_dashboardcontent_iscollapsible_check` | `iscollapsible = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_dashboardcontent.pa_dashboardcontent_isembedreportcontent_check` | `isembedreportcontent = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_dashboardcontent.pa_dashboardcontent_ismaximizable_check` | `ismaximizable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_dashboardcontent.pa_dashboardcontent_isshowindashboard_check` | `isshowindashboard = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_dashboardcontent.pa_dashboardcontent_isshowinlogin_check` | `isshowinlogin = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_dashboardcontent.pa_dashboardcontent_isshowtitle_check` | `isshowtitle = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 8 rows).

| table | columns |
|---|---|
| [AD_CHART](../../../source/data-model/ad/ad_chart.md) | pa_dashboardcontent.ad_chart_id → ad_chart.ad_chart_id |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | pa_dashboardcontent.ad_printformat_id → ad_printformat.ad_printformat_id |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | pa_dashboardcontent.ad_process_id → ad_process.ad_process_id |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | pa_dashboardcontent.ad_role_id → ad_role.ad_role_id |
| [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) | pa_dashboardcontent.ad_statusline_id → ad_statusline.ad_statusline_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pa_dashboardcontent.ad_user_id → ad_user.ad_user_id |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | pa_dashboardcontent.ad_window_id → ad_window.ad_window_id |
| [PA_GOAL](../../../source/data-model/pa/pa_goal.md) | pa_dashboardcontent.pa_goal_id → pa_goal.pa_goal_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_column.pa_dashboardcontent_id → pa_dashboardcontent.pa_dashboardcontent_id | NO ACTION |
| [AD_USERDEF_FIELD](../../../source/data-model/ad/ad_userdef_field.md) | ad_userdef_field.pa_dashboardcontent_id → pa_dashboardcontent.pa_dashboardcontent_id | NO ACTION |
| [PA_DASHBOARDCONTENT_ACCESS](../../../source/data-model/pa/pa_dashboardcontent_access.md) | pa_dashboardcontent_access.pa_dashboardcontent_id → pa_dashboardcontent.pa_dashboardcontent_id | NO ACTION |
| [PA_DASHBOARDCONTENT_TRL](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | pa_dashboardcontent_trl.pa_dashboardcontent_id → pa_dashboardcontent.pa_dashboardcontent_id | NO ACTION |
| [PA_DASHBOARDPREFERENCE](../../../source/data-model/pa/pa_dashboardpreference.md) | pa_dashboardpreference.pa_dashboardcontent_id → pa_dashboardcontent.pa_dashboardcontent_id | NO ACTION |

```mermaid
erDiagram
  AD_CHART ||--o{ PA_DASHBOARDCONTENT : ""
  AD_PRINTFORMAT ||--o{ PA_DASHBOARDCONTENT : ""
  AD_PROCESS ||--o{ PA_DASHBOARDCONTENT : ""
  AD_ROLE ||--o{ PA_DASHBOARDCONTENT : ""
  AD_STATUSLINE ||--o{ PA_DASHBOARDCONTENT : ""
  AD_USER ||--o{ PA_DASHBOARDCONTENT : ""
  AD_WINDOW ||--o{ PA_DASHBOARDCONTENT : ""
  PA_DASHBOARDCONTENT ||--o{ AD_COLUMN : ""
  PA_DASHBOARDCONTENT ||--o{ AD_USERDEF_FIELD : ""
  PA_DASHBOARDCONTENT ||--o{ PA_DASHBOARDCONTENT_ACCESS : ""
  PA_DASHBOARDCONTENT ||--o{ PA_DASHBOARDCONTENT_TRL : ""
  PA_DASHBOARDCONTENT ||--o{ PA_DASHBOARDPREFERENCE : ""
  PA_GOAL ||--o{ PA_DASHBOARDCONTENT : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `GOALDISPLAY` | `C` | Chart |
| `GOALDISPLAY` | `G` | Gauge Indicator |
| `GOALDISPLAY` | `T` | HTML Table |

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
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

61 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-11-28T06:13 | iD12 | `add_column` | Help | IDEMPIERE-6291 |
| 2024-11-28T06:13 | iD12 | `add_column` | Help | IDEMPIERE-6291 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-11-29T08:11 | iD10 | `add_constraint` |  | IDEMPIERE-5490 |
| 2022-11-29T08:11 | iD10 | `add_column` | AD_PrintFormat_ID | IDEMPIERE-5490 |
| 2022-11-29T08:11 | iD10 | `add_column` | AD_PrintFormat_ID | IDEMPIERE-5490 |
| 2022-11-29T08:11 | iD10 | `add_constraint` |  | IDEMPIERE-5490 |
| 2022-09-06T15:47 | iD10 | `add_column` | IsMaximizable | IDEMPIERE-5409 |
| 2022-09-06T15:47 | iD10 | `add_column` | IsMaximizable | IDEMPIERE-5409 |
| 2022-08-22T09:22 | iD10 | `add_constraint` |  | IDEMPIERE-5393 |
| 2022-08-22T09:22 | iD10 | `add_column` | AD_StatusLine_ID | IDEMPIERE-5393 |
| 2022-08-22T09:22 | iD10 | `add_constraint` |  | IDEMPIERE-5393 |
| 2022-08-22T09:22 | iD10 | `add_column` | AD_StatusLine_ID | IDEMPIERE-5393 |
| 2022-07-12T16:57 | iD10 | `add_column` | IsShowTitle | IDEMPIERE-5342 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_dashboardcontent.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
