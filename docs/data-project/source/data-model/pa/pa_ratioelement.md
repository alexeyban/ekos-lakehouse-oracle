---
title: "PA_RATIOELEMENT"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4a0b9f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_RATIOELEMENT

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_RatioElement`, access level 2 - Client.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `pa_ratioelement_id` | Ratio Element | numeric(10,0) | PK | yes |  | Performance Ratio Element |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `pa_ratio_id` | Ratio | numeric(10,0) | → [PA_RATIO](../../../source/data-model/pa/pa_ratio.md) | yes |  | Performance Ratio |
| `ratiooperand` | Operand | character(1) |  | yes | `D` Divide, `M` Multiply, `N` Minus, [1 more](#codes) | Ratio Operand |
| `ratioelementtype` | Element Type | character(1) |  | yes | `A` Account Value, `C` Constant, `R` Ratio, [1 more](#codes) | Ratio Element Type |
| `account_id` | Account | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | Account used |
| `pa_ratioused_id` | Ratio Used | numeric(10,0) | → [PA_RATIO](../../../source/data-model/pa/pa_ratio.md) (code) |  |  | Performance Ratio Used |
| `pa_measurecalc_id` | Measure Calculation | numeric(10,0) | → [PA_MEASURECALC](../../../source/data-model/pa/pa_measurecalc.md) |  |  | Calculation method for measuring performance |
| `constantvalue` | Constant Value | numeric |  |  |  | Constant value |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `postingtype` | Posting Type | character(1) |  |  | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction |
| `pa_ratioelement_uu` | PA_RatioElement_UU | character varying(36) |  |  |  | PA_RatioElement_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pa_ratioelement.pa_ratioelement_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | pa_ratioelement.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [PA_MEASURECALC](../../../source/data-model/pa/pa_measurecalc.md) | pa_ratioelement.pa_measurecalc_id → pa_measurecalc.pa_measurecalc_id | NO ACTION |
| [PA_RATIO](../../../source/data-model/pa/pa_ratio.md) | pa_ratioelement.pa_ratio_id → pa_ratio.pa_ratio_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ELEMENTVALUE ||--o{ PA_RATIOELEMENT : ""
  PA_MEASURECALC ||--o{ PA_RATIOELEMENT : ""
  PA_RATIO ||--o{ PA_RATIOELEMENT : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |
| `RATIOELEMENTTYPE` | `A` | Account Value |
| `RATIOELEMENTTYPE` | `C` | Constant |
| `RATIOELEMENTTYPE` | `R` | Ratio |
| `RATIOELEMENTTYPE` | `X` | Calculation |
| `RATIOOPERAND` | `D` | Divide |
| `RATIOOPERAND` | `M` | Multiply |
| `RATIOOPERAND` | `N` | Minus |
| `RATIOOPERAND` | `P` | Plus |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

21 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PA_RATIOELEMENT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_ratioelement.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
