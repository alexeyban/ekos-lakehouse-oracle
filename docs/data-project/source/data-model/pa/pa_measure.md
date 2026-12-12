---
title: "PA_MEASURE"
order: 15
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5053b7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_MEASURE

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_Measure`, access level 6 - System - Client.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `pa_measure_id` | Measure | numeric(10,0) | PK | yes |  | Concrete Performance Measurement |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `measuretype` | Measure Type | character(1) |  | yes | `A` Achievements, `C` Calculated, `M` Manual, [4 more](#codes) | Determines how the actual performance is derived |
| `manualactual` | Manual Actual | numeric |  |  |  | Manually entered actual value |
| `manualnote` | Note | character varying(2000) |  |  |  | Note for manual entry |
| `calculationclass` | Calculation Class | character varying(60) |  |  |  | Java Class for calculation, implementing Interface Measure |
| `pa_measurecalc_id` | Measure Calculation | numeric(10,0) | → [PA_MEASURECALC](../../../source/data-model/pa/pa_measurecalc.md) |  |  | Calculation method for measuring performance |
| `pa_benchmark_id` | Benchmark | numeric(10,0) | → [PA_BENCHMARK](../../../source/data-model/pa/pa_benchmark.md) |  |  | Performance Benchmark |
| `pa_ratio_id` | Ratio | numeric(10,0) | → [PA_RATIO](../../../source/data-model/pa/pa_ratio.md) |  |  | Performance Ratio |
| `pa_hierarchy_id` | Reporting Hierarchy | numeric(10,0) | → [PA_HIERARCHY](../../../source/data-model/pa/pa_hierarchy.md) |  |  | Optional Reporting Hierarchy - If not selected the default hierarchy trees are used. |
| `measuredatatype` | Measure Data Type | character(1) |  | yes | `S` Status Qty/Amount, `T` Qty/Amount in Time | Type of data - Status or in Time |
| `r_requesttype_id` | Request Type | numeric(10,0) | → [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) |  |  | Type of request (e.g. Inquiry, Complaint, ..) |
| `c_projecttype_id` | Project Type | numeric(10,0) | → [C_PROJECTTYPE](../../../source/data-model/c/c_projecttype.md) |  |  | Type of the project |
| `pa_measure_uu` | PA_Measure_UU | character varying(36) |  |  |  | PA_Measure_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pa_measure.pa_measure_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [C_PROJECTTYPE](../../../source/data-model/c/c_projecttype.md) | pa_measure.c_projecttype_id → c_projecttype.c_projecttype_id |
| [PA_BENCHMARK](../../../source/data-model/pa/pa_benchmark.md) | pa_measure.pa_benchmark_id → pa_benchmark.pa_benchmark_id |
| [PA_HIERARCHY](../../../source/data-model/pa/pa_hierarchy.md) | pa_measure.pa_hierarchy_id → pa_hierarchy.pa_hierarchy_id |
| [PA_MEASURECALC](../../../source/data-model/pa/pa_measurecalc.md) | pa_measure.pa_measurecalc_id → pa_measurecalc.pa_measurecalc_id |
| [PA_RATIO](../../../source/data-model/pa/pa_ratio.md) | pa_measure.pa_ratio_id → pa_ratio.pa_ratio_id |
| [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) | pa_measure.r_requesttype_id → r_requesttype.r_requesttype_id |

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `MEASUREDATATYPE` | `S` | Status Qty/Amount |
| `MEASUREDATATYPE` | `T` | Qty/Amount in Time |
| `MEASURETYPE` | `A` | Achievements |
| `MEASURETYPE` | `C` | Calculated |
| `MEASURETYPE` | `M` | Manual |
| `MEASURETYPE` | `P` | Project |
| `MEASURETYPE` | `Q` | Request |
| `MEASURETYPE` | `R` | Ratio |
| `MEASURETYPE` | `U` | User defined |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

31 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | IDEMPIERE-3862 |

column is given for 1 of 15 rows only: 2020-08-04T01:00 i7.1z (tmp_col_2_tmp).

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_measure.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
