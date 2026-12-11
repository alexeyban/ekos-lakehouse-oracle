---
title: "PA_DASHBOARDPREFERENCE"
order: 8
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ce33ef
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_DASHBOARDPREFERENCE

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_DashboardPreference`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_role_id` | numeric(10,0) |  | yes | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `ad_user_id` | numeric(10,0) |  | yes | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `columnno` | numeric(10,0) |  |  | Column No |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `iscollapsedbydefault` | character(1) |  | yes | Collapsed By Default |  |  |  |
| `isshowindashboard` | character(1) |  | yes | Show in Dashboard |  |  |  |
| `line` | numeric |  |  | Line No |  |  |  |
| `pa_dashboardcontent_id` | numeric(10,0) |  | yes | Dashboard Content | [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) |  |  |
| `pa_dashboardpreference_id` | numeric(10,0) | PK | yes | Dashboard Preference |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `pa_dashboardpreference_uu` | character varying(36) |  |  | PA_DashboardPreference_UU |  |  |  |
| `flexgrow` | numeric(10,0) |  | yes | Flex Grow |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.pa_dashboardpreference.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
