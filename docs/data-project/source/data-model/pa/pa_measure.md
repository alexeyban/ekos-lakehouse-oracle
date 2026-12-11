---
title: "PA_MEASURE"
order: 15
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.eb3211
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_MEASURE

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_Measure`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `pa_measure_id` | numeric(10,0) | PK | yes | Measure |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `measuretype` | character(1) |  | yes | Measure Type |  |  |  |
| `manualactual` | numeric |  |  | Manual Actual |  |  |  |
| `manualnote` | character varying(2000) |  |  | Note |  |  |  |
| `calculationclass` | character varying(60) |  |  | Calculation Class |  |  |  |
| `pa_measurecalc_id` | numeric(10,0) |  |  | Measure Calculation | [PA_MEASURECALC](../../../source/data-model/pa/pa_measurecalc.md) |  |  |
| `pa_benchmark_id` | numeric(10,0) |  |  | Benchmark | [PA_BENCHMARK](../../../source/data-model/pa/pa_benchmark.md) |  |  |
| `pa_ratio_id` | numeric(10,0) |  |  | Ratio | [PA_RATIO](../../../source/data-model/pa/pa_ratio.md) |  |  |
| `pa_hierarchy_id` | numeric(10,0) |  |  | Reporting Hierarchy | [PA_HIERARCHY](../../../source/data-model/pa/pa_hierarchy.md) |  |  |
| `measuredatatype` | character(1) |  | yes | Measure Data Type |  |  |  |
| `r_requesttype_id` | numeric(10,0) |  |  | Request Type | [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) |  |  |
| `c_projecttype_id` | numeric(10,0) |  |  | Project Type | [C_PROJECTTYPE](../../../source/data-model/c/c_projecttype.md) |  |  |
| `pa_measure_uu` | character varying(36) |  |  | PA_Measure_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pa_measure.pa_measure_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_PROJECTTYPE](../../../source/data-model/c/c_projecttype.md) | pa_measure.c_projecttype_id → c_projecttype.c_projecttype_id | NO ACTION |
| [PA_BENCHMARK](../../../source/data-model/pa/pa_benchmark.md) | pa_measure.pa_benchmark_id → pa_benchmark.pa_benchmark_id | NO ACTION |
| [PA_HIERARCHY](../../../source/data-model/pa/pa_hierarchy.md) | pa_measure.pa_hierarchy_id → pa_hierarchy.pa_hierarchy_id | NO ACTION |
| [PA_MEASURECALC](../../../source/data-model/pa/pa_measurecalc.md) | pa_measure.pa_measurecalc_id → pa_measurecalc.pa_measurecalc_id | NO ACTION |
| [PA_RATIO](../../../source/data-model/pa/pa_ratio.md) | pa_measure.pa_ratio_id → pa_ratio.pa_ratio_id | NO ACTION |
| [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) | pa_measure.r_requesttype_id → r_requesttype.r_requesttype_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PA_ACHIEVEMENT](../../../source/data-model/pa/pa_achievement.md) | pa_achievement.pa_measure_id → pa_measure.pa_measure_id | NO ACTION |
| [PA_GOAL](../../../source/data-model/pa/pa_goal.md) | pa_goal.pa_measure_id → pa_measure.pa_measure_id | NO ACTION |

```mermaid
erDiagram
  C_PROJECTTYPE ||--o{ PA_MEASURE : ""
  PA_BENCHMARK ||--o{ PA_MEASURE : ""
  PA_HIERARCHY ||--o{ PA_MEASURE : ""
  PA_MEASURE ||--o{ PA_ACHIEVEMENT : ""
  PA_MEASURE ||--o{ PA_GOAL : ""
  PA_MEASURECALC ||--o{ PA_MEASURE : ""
  PA_RATIO ||--o{ PA_MEASURE : ""
  R_REQUESTTYPE ||--o{ PA_MEASURE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

31 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.pa_measure.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
