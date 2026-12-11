---
title: "PA_DASHBOARDCONTENT"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1f5ffa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_DASHBOARDCONTENT

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_DashboardContent`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `pa_dashboardcontent_id` | numeric(10,0) | PK | yes | Dashboard Content |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(120) |  | yes | Name |  |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `html` | text |  |  | HTML |  |  |  |
| `line` | numeric |  |  | Line No |  |  |  |
| `pa_goal_id` | numeric(10,0) |  |  | Goal | [PA_GOAL](../../../source/data-model/pa/pa_goal.md) |  |  |
| `columnno` | numeric(10,0) |  |  | Column No |  |  |  |
| `zulfilepath` | character varying(255) |  |  | Gadget URI |  |  |  |
| `iscollapsible` | character(1) |  | yes | Collapsible |  |  |  |
| `goaldisplay` | character(1) |  |  | Goal Display |  |  |  |
| `pa_dashboardcontent_uu` | character varying(36) |  |  | PA_DashboardContent_UU |  |  |  |
| `isshowindashboard` | character(1) |  | yes | Show in Dashboard |  |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `isembedreportcontent` | character(1) |  | yes | Embed Report Content |  |  |  |
| `processparameters` | character varying(2000) |  |  | Process Parameters |  |  |  |
| `iscollapsedbydefault` | character(1) |  | yes | Collapsed By Default |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `isshowinlogin` | character(1) |  |  | Show on Login |  |  |  |
| `ad_chart_id` | numeric(10,0) |  |  | Chart | [AD_CHART](../../../source/data-model/ad/ad_chart.md) |  |  |
| `isshowtitle` | character(1) |  | yes | Show Title |  |  |  |
| `ad_statusline_id` | numeric(10,0) |  |  | Status Line | [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) |  |  |
| `ismaximizable` | character(1) |  | yes | Maximizable |  |  |  |
| `ad_printformat_id` | numeric(10,0) |  |  | Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| [AD_CHART](../../../source/data-model/ad/ad_chart.md) | pa_dashboardcontent.ad_chart_id → ad_chart.ad_chart_id | NO ACTION |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | pa_dashboardcontent.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | pa_dashboardcontent.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | pa_dashboardcontent.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) | pa_dashboardcontent.ad_statusline_id → ad_statusline.ad_statusline_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pa_dashboardcontent.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | pa_dashboardcontent.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [PA_GOAL](../../../source/data-model/pa/pa_goal.md) | pa_dashboardcontent.pa_goal_id → pa_goal.pa_goal_id | NO ACTION |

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

## Notes

<!-- ekos:manual id="table.pa_dashboardcontent.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
