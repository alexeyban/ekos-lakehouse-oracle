---
title: "PA_REPORTLINE"
order: 24
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a75409
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_REPORTLINE

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_ReportLine`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `pa_reportline_id` | numeric(10,0) | PK | yes | Report Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `pa_reportlineset_id` | numeric(10,0) |  | yes | Report Line Set | [PA_REPORTLINESET](../../../source/data-model/pa/pa_reportlineset.md) |  |  |
| `name` | character varying(255) |  | yes | Name |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `parent_id` | numeric(10,0) |  |  |  |  |  |  |
| `issummary` | character(1) |  | yes |  |  |  |  |
| `linetype` | character(1) |  | yes | Line Type |  |  |  |
| `calculationtype` | character(1) |  |  | Calculation |  |  |  |
| `oper_1_id` | numeric(10,0) |  |  | Operand 1 | [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) |  |  |
| `oper_2_id` | numeric(10,0) |  |  | Operand 2 | [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) |  |  |
| `postingtype` | character(1) |  |  | Posting Type |  |  |  |
| `gl_budget_id` | numeric(10,0) |  |  | Budget | [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) |  |  |
| `amounttype` | character(2) |  |  |  |  |  |  |
| `paamounttype` | character(1) |  |  | Amount Type |  |  |  |
| `paperiodtype` | character(1) |  |  | Period Type |  |  |  |
| `pa_reportline_uu` | character varying(36) |  |  | PA_ReportLine_UU |  |  |  |
| `isinversedebitcreditonly` | character(1) |  | yes | Inverse Operation for Debit/Credit Only Column |  |  |  |
| `isshowoppositesign` | character(1) |  |  | Show Opposite Sign |  |  |  |
| `overlinestroketype` | character varying(3) |  |  | Overline Stroke Type |  |  |  |
| `underlinestroketype` | character varying(3) |  |  | Underline Stroke Type |  |  |  |
| `roundfactor` | numeric(10,0) |  |  | Round Factor |  |  |  |
| `multiplier` | numeric |  |  | Multiplier |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pa_reportline.pa_reportline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportline.pa_reportline_isinversedebitcreditonly_check` | `isinversedebitcreditonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportline.pa_reportline_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportline.pa_reportline_isshowoppositesign_check` | `isshowoppositesign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) | pa_reportline.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |
| [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) | pa_reportline.oper_1_id → pa_reportline.pa_reportline_id | SET NULL |
| [PA_REPORTLINESET](../../../source/data-model/pa/pa_reportlineset.md) | pa_reportline.pa_reportlineset_id → pa_reportlineset.pa_reportlineset_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_REPORTLINE` | i_reportline.pa_reportline_id → pa_reportline.pa_reportline_id | SET NULL |
| [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) | pa_reportline.oper_1_id → pa_reportline.pa_reportline_id | SET NULL |
| [PA_REPORTLINE_TRL](../../../source/data-model/pa/pa_reportline_trl.md) | pa_reportline_trl.pa_reportline_id → pa_reportline.pa_reportline_id | CASCADE |
| [PA_REPORTSOURCE](../../../source/data-model/pa/pa_reportsource.md) | pa_reportsource.pa_reportline_id → pa_reportline.pa_reportline_id | CASCADE |
| `T_REPORT` | t_report.pa_reportline_id → pa_reportline.pa_reportline_id | CASCADE |

```mermaid
erDiagram
  GL_BUDGET ||--o{ PA_REPORTLINE : ""
  PA_REPORTLINE ||--o{ I_REPORTLINE : ""
  PA_REPORTLINE ||--o{ PA_REPORTLINE : ""
  PA_REPORTLINE ||--o{ PA_REPORTLINE_TRL : ""
  PA_REPORTLINE ||--o{ PA_REPORTSOURCE : ""
  PA_REPORTLINE ||--o{ T_REPORT : ""
  PA_REPORTLINESET ||--o{ PA_REPORTLINE : ""
```

## How it changes

- updates: **raw_sql_sets_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, insert, update |  |  |
| component | `org.adempiere.base` | read |  |  |

## Schema history

37 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-10-11T17:20 | i9 | `add_column` | RoundFactor | IDEMPIERE-5445 |
| 2022-10-11T17:20 | i9 | `add_column` | Multiplier | IDEMPIERE-5445 |
| 2022-10-11T17:20 | i9 | `add_column` | RoundFactor | IDEMPIERE-5445 |
| 2022-10-11T17:20 | i9 | `add_column` | Multiplier | IDEMPIERE-5445 |
| 2022-03-26T18:37 | iD10 | `modify_column` | Name | IDEMPIERE-4550 |
| 2022-03-26T18:37 | iD10 | `modify_column` | Name | IDEMPIERE-4550 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.pa_reportline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
