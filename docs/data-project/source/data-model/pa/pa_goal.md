---
title: "PA_GOAL"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5c91ea
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_GOAL

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_Goal`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `pa_goal_id` | numeric(10,0) | PK | yes | Goal |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `note` | character varying(2000) |  |  | Note |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `pa_colorschema_id` | numeric(10,0) |  | yes | Color Schema | [PA_COLORSCHEMA](../../../source/data-model/pa/pa_colorschema.md) |  |  |
| `issummary` | character(1) |  | yes | Summary Level |  |  |  |
| `pa_goalparent_id` | numeric(10,0) |  |  | Parent Goal | [PA_GOAL](../../../source/data-model/pa/pa_goal.md) |  |  |
| `pa_measure_id` | numeric(10,0) |  |  | Measure | [PA_MEASURE](../../../source/data-model/pa/pa_measure.md) |  |  |
| `relativeweight` | numeric |  |  | Relative Weight |  |  |  |
| `measuretarget` | numeric |  | yes | Measure Target |  |  |  |
| `measurescope` | character(1) |  | yes | Measure Scope |  |  |  |
| `measuredisplay` | character(1) |  |  | Measure Display |  |  |  |
| `datefrom` | timestamp without time zone |  |  | Date From |  |  |  |
| `dateto` | timestamp without time zone |  |  | Date To |  |  |  |
| `measureactual` | numeric |  |  | Measure Actual |  |  |  |
| `goalperformance` | numeric |  |  | Performance Goal |  |  |  |
| `datelastrun` | timestamp without time zone |  |  | Date Last Run |  |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `charttype` | character varying(2) |  | yes | Chart Type |  |  |  |
| `pa_goal_uu` | character varying(36) |  |  | PA_Goal_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.pa_goal.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
