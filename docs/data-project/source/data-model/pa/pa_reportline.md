---
title: "PA_REPORTLINE"
order: 24
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9f52fe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_REPORTLINE

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_ReportLine`, access level 3 - Client - Org.

## Columns

31 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `pa_reportline_id` | Report Line | numeric(10,0) | PK | yes |  | Report Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `pa_reportlineset_id` | Report Line Set | numeric(10,0) | → [PA_REPORTLINESET](../../../source/data-model/pa/pa_reportlineset.md) | yes |  | Report Line Set |
| `name` | Name | character varying(255) |  | yes |  | Alphanumeric identifier of the entity |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `isprinted` | Printed | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document / line is printed; default `'Y'::bpchar` |
| `parent_id` |  | numeric(10,0) |  |  |  |  |
| `issummary` |  | character(1) |  | yes |  | default `'N'::bpchar` |
| `linetype` | Line Type | character(1) |  | yes | `B` Blank line, `C` Calculation, `S` Segment Value | Line Type |
| `calculationtype` | Calculation | character(1) |  |  | `A` Add (Op1+Op2), `P` Percentage (Op1 of Op2), `R` Add Range (Op1 to Op2), [1 more](#codes) | Calculation |
| `oper_1_id` | Operand 1 | numeric(10,0) | → [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) |  |  | First operand for calculation |
| `oper_2_id` | Operand 2 | numeric(10,0) | → [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) (code) |  |  | Second operand for calculation |
| `postingtype` | Posting Type | character(1) |  |  | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction |
| `gl_budget_id` | Budget | numeric(10,0) | → [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) |  |  | General Ledger Budget |
| `amounttype` |  | character(2) |  |  |  |  |
| `paamounttype` | Amount Type | character(1) |  |  | `B` Balance (expected sign), `C` Credit Only, `D` Debit Only, [3 more](#codes) | PA Amount Type for reporting; default `NULL::bpchar` |
| `paperiodtype` | Period Type | character(1) |  |  | `N` Natural, `P` Period, `T` Total, [1 more](#codes) | PA Period Type; default `NULL::bpchar` |
| `pa_reportline_uu` | PA_ReportLine_UU | character varying(36) |  |  |  | PA_ReportLine_UU; default `NULL::character varying` |
| `isinversedebitcreditonly` | Inverse Operation for Debit/Credit Only Column | character(1) |  | yes | `Y` yes, `N` no | Apply inverse operation to debit or credit only column; default `'N'::bpchar` |
| `isshowoppositesign` | Show Opposite Sign | character(1) |  |  | `Y` yes, `N` no | Display values with the opposite sign; default `'N'::bpchar` |
| `overlinestroketype` | Overline Stroke Type | character varying(3) |  |  | `DDS` Double Dashed, `DDT` Double Dotted, `DS` Dashed, [3 more](#codes) | Overline Stroke Type; default `NULL::character varying` |
| `underlinestroketype` | Underline Stroke Type | character varying(3) |  |  | `DDS` Double Dashed, `DDT` Double Dotted, `DS` Dashed, [3 more](#codes) | Underline Stroke Type; default `NULL::character varying` |
| `roundfactor` | Round Factor | numeric(10,0) |  |  |  | Round Factor; default `NULL::numeric` |
| `multiplier` | Multiplier | numeric |  |  |  | Type Multiplier (Credit = -1) |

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

## Codes

The values the application's code names for 7 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CALCULATIONTYPE` | `A` | Add (Op1+Op2) |
| `CALCULATIONTYPE` | `P` | Percentage (Op1 of Op2) |
| `CALCULATIONTYPE` | `R` | Add Range (Op1 to Op2) |
| `CALCULATIONTYPE` | `S` | Subtract (Op1-Op2) |
| `LINETYPE` | `B` | Blank line |
| `LINETYPE` | `C` | Calculation |
| `LINETYPE` | `S` | Segment Value |
| `OVERLINESTROKETYPE` | `DDS` | Double Dashed |
| `OVERLINESTROKETYPE` | `DDT` | Double Dotted |
| `OVERLINESTROKETYPE` | `DS` | Dashed |
| `OVERLINESTROKETYPE` | `DSD` | Double Solid |
| `OVERLINESTROKETYPE` | `DT` | Dotted |
| `OVERLINESTROKETYPE` | `SD` | Solid |
| `PAAMOUNTTYPE` | `B` | Balance (expected sign) |
| `PAAMOUNTTYPE` | `C` | Credit Only |
| `PAAMOUNTTYPE` | `D` | Debit Only |
| `PAAMOUNTTYPE` | `Q` | Quantity (expected sign) |
| `PAAMOUNTTYPE` | `R` | Quantity (accounted sign) |
| `PAAMOUNTTYPE` | `S` | Balance (accounted sign) |
| `PAPERIODTYPE` | `N` | Natural |
| `PAPERIODTYPE` | `P` | Period |
| `PAPERIODTYPE` | `T` | Total |
| `PAPERIODTYPE` | `Y` | Year |
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |
| `UNDERLINESTROKETYPE` | `DDS` | Double Dashed |
| `UNDERLINESTROKETYPE` | `DDT` | Double Dotted |
| `UNDERLINESTROKETYPE` | `DS` | Dashed |
| `UNDERLINESTROKETYPE` | `DSD` | Double Solid |
| `UNDERLINESTROKETYPE` | `DT` | Dotted |
| `UNDERLINESTROKETYPE` | `SD` | Solid |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_reportline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
