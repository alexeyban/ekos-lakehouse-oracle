---
title: "PA_DASHBOARDPREFERENCE"
order: 8
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ea715d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_DASHBOARDPREFERENCE

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_DashboardPreference`, access level 6 - System - Client.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) | yes |  | Responsibility Role; default `0` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User within the system - Internal or Business Partner Contact; default `0` |
| `columnno` | Column No | numeric(10,0) |  |  |  | Dashboard content column number; default `1` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `iscollapsedbydefault` | Collapsed By Default | character(1) |  | yes | `Y` yes, `N` no | Flag to set the initial state of collapsible field group.; default `'N'::bpchar` |
| `isshowindashboard` | Show in Dashboard | character(1) |  | yes | `Y` yes, `N` no | Show the dashlet in the dashboard; default `'Y'::bpchar` |
| `line` | Line No | numeric |  |  |  | Unique line for this document |
| `pa_dashboardcontent_id` | Dashboard Content | numeric(10,0) | → [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | yes |  | Dashboard Content |
| `pa_dashboardpreference_id` | Dashboard Preference | numeric(10,0) | PK | yes |  | Dashboard Preference |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `pa_dashboardpreference_uu` | PA_DashboardPreference_UU | character varying(36) |  |  |  | PA_DashboardPreference_UU; default `NULL::character varying` |
| `flexgrow` | Flex Grow | numeric(10,0) |  | yes |  | This defines the ability for a flex item to grow if necessary. It accepts a unitless value that serves as a proportion. It dictates what amount of the available space inside the flex container the item should take up.; default `'1'::numeric` |

## Check constraints

| name | expression |
|---|---|
| `pa_dashboardpreference.pa_dashboardpreference_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_dashboardpreference.pa_dashboardpreference_iscollapsedbydefault_check` | `iscollapsedbydefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_dashboardpreference.pa_dashboardpreference_isshowindashboard_check` | `isshowindashboard = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | pa_dashboardpreference.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pa_dashboardpreference.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | pa_dashboardpreference.pa_dashboardcontent_id → pa_dashboardcontent.pa_dashboardcontent_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ROLE ||--o{ PA_DASHBOARDPREFERENCE : ""
  AD_USER ||--o{ PA_DASHBOARDPREFERENCE : ""
  PA_DASHBOARDCONTENT ||--o{ PA_DASHBOARDPREFERENCE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

23 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-03-03T11:41 | iD13 | `create_index` |  | IDEMPIERE-6888 |
| 2026-03-03T11:41 | iD13 | `create_index` |  | IDEMPIERE-6888 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-08-18T11:13 | iD10 | `add_column` | FlexGrow | IDEMPIERE-5389 |
| 2022-08-18T11:13 | iD10 | `add_column` | FlexGrow | IDEMPIERE-5389 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PA_DASHBOARDPREFERENCE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_dashboardpreference.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
