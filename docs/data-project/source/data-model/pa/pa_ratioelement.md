---
title: "PA_RATIOELEMENT"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.38f711
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_RATIOELEMENT

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_RatioElement`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `pa_ratioelement_id` | numeric(10,0) | PK | yes | Ratio Element |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `pa_ratio_id` | numeric(10,0) |  | yes | Ratio | [PA_RATIO](../../../source/data-model/pa/pa_ratio.md) |  |  |
| `ratiooperand` | character(1) |  | yes | Operand |  |  |  |
| `ratioelementtype` | character(1) |  | yes | Element Type |  |  |  |
| `account_id` | numeric(10,0) |  |  | Account | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `pa_ratioused_id` | numeric(10,0) |  |  | Ratio Used | [PA_RATIO](../../../source/data-model/pa/pa_ratio.md) |  |  |
| `pa_measurecalc_id` | numeric(10,0) |  |  | Measure Calculation | [PA_MEASURECALC](../../../source/data-model/pa/pa_measurecalc.md) |  |  |
| `constantvalue` | numeric |  |  | Constant Value |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `postingtype` | character(1) |  |  | Posting Type |  |  |  |
| `pa_ratioelement_uu` | character varying(36) |  |  | PA_RatioElement_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.pa_ratioelement.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
