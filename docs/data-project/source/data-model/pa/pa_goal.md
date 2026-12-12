---
title: "PA_GOAL"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.1e8cb0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_GOAL

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_Goal`, access level 6 - System - Client.

## Columns

29 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `pa_goal_id` | Goal | numeric(10,0) | PK | yes |  | Performance Goal |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first; default `0` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `note` | Note | character varying(2000) |  |  |  | Optional additional user defined information |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `pa_colorschema_id` | Color Schema | numeric(10,0) | → [PA_COLORSCHEMA](../../../source/data-model/pa/pa_colorschema.md) | yes |  | Performance Color Schema |
| `issummary` | Summary Level | character(1) |  | yes | `Y` yes, `N` no | This is a summary entity; default `'N'::bpchar` |
| `pa_goalparent_id` | Parent Goal | numeric(10,0) | → [PA_GOAL](../../../source/data-model/pa/pa_goal.md) |  |  | Parent Goal |
| `pa_measure_id` | Measure | numeric(10,0) | → [PA_MEASURE](../../../source/data-model/pa/pa_measure.md) |  |  | Concrete Performance Measurement |
| `relativeweight` | Relative Weight | numeric |  |  |  | Relative weight of this step (0 = ignored) |
| `measuretarget` | Measure Target | numeric |  | yes |  | Target value for measure; default `0` |
| `measurescope` | Measure Scope | character(1) |  | yes | `0` Total, `1` Year, `3` Quarter, [3 more](#codes) | Performance Measure Scope |
| `measuredisplay` | Measure Display | character(1) |  |  | `0` Total, `1` Year, `3` Quarter, [3 more](#codes) | Measure Scope initially displayed |
| `datefrom` | Date From | timestamp without time zone |  |  |  | Starting date for a range |
| `dateto` | Date To | timestamp without time zone |  |  |  | End date of a date range |
| `measureactual` | Measure Actual | numeric |  |  |  | Actual value that has been measured.; default `0` |
| `goalperformance` | Performance Goal | numeric |  |  |  | Target achievement from 0..1 |
| `datelastrun` | Date Last Run | timestamp without time zone |  |  |  | Date the process was last run. |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  | Responsibility Role |
| `charttype` | Chart Type | character varying(2) |  | yes | `AC` Area Chart, `BC` Bar Chart, `LC` Line Chart, [3 more](#codes) | Type of chart to render; default `'BC'::character varying` |
| `pa_goal_uu` | PA_Goal_UU | character varying(36) |  |  |  | PA_Goal_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pa_goal.pa_goal_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | pa_goal.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pa_goal.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [PA_COLORSCHEMA](../../../source/data-model/pa/pa_colorschema.md) | pa_goal.pa_colorschema_id → pa_colorschema.pa_colorschema_id | NO ACTION |
| [PA_GOAL](../../../source/data-model/pa/pa_goal.md) | pa_goal.pa_goalparent_id → pa_goal.pa_goal_id | NO ACTION |
| [PA_MEASURE](../../../source/data-model/pa/pa_measure.md) | pa_goal.pa_measure_id → pa_measure.pa_measure_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | pa_dashboardcontent.pa_goal_id → pa_goal.pa_goal_id | NO ACTION |
| [PA_GOAL](../../../source/data-model/pa/pa_goal.md) | pa_goal.pa_goalparent_id → pa_goal.pa_goal_id | NO ACTION |
| [PA_GOALRESTRICTION](../../../source/data-model/pa/pa_goalrestriction.md) | pa_goalrestriction.pa_goal_id → pa_goal.pa_goal_id | NO ACTION |

```mermaid
erDiagram
  AD_ROLE ||--o{ PA_GOAL : ""
  AD_USER ||--o{ PA_GOAL : ""
  PA_COLORSCHEMA ||--o{ PA_GOAL : ""
  PA_GOAL ||--o{ PA_DASHBOARDCONTENT : ""
  PA_GOAL ||--o{ PA_GOAL : ""
  PA_GOAL ||--o{ PA_GOALRESTRICTION : ""
  PA_MEASURE ||--o{ PA_GOAL : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CHARTTYPE` | `AC` | Area Chart |
| `CHARTTYPE` | `BC` | Bar Chart |
| `CHARTTYPE` | `LC` | Line Chart |
| `CHARTTYPE` | `PC` | Pie Chart |
| `CHARTTYPE` | `RC` | Ring Chart |
| `CHARTTYPE` | `WC` | Waterfall Chart |
| `MEASUREDISPLAY` | `0` | Total |
| `MEASUREDISPLAY` | `1` | Year |
| `MEASUREDISPLAY` | `3` | Quarter |
| `MEASUREDISPLAY` | `5` | Month |
| `MEASUREDISPLAY` | `7` | Week |
| `MEASUREDISPLAY` | `8` | Day |
| `MEASURESCOPE` | `0` | Total |
| `MEASURESCOPE` | `1` | Year |
| `MEASURESCOPE` | `3` | Quarter |
| `MEASURESCOPE` | `5` | Month |
| `MEASURESCOPE` | `7` | Week |
| `MEASURESCOPE` | `8` | Day |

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

31 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.GoalPerformance.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.MeasureActual.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.RelativeWeight.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_goal.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
