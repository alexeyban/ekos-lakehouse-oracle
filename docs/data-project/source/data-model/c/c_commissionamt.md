---
title: "C_COMMISSIONAMT"
order: 55
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1236fb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_COMMISSIONAMT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_CommissionAmt`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_commissionamt_id` | numeric(10,0) | PK | yes | Commission Amount |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_commissionrun_id` | numeric(10,0) |  | yes | Commission Run | [C_COMMISSIONRUN](../../../source/data-model/c/c_commissionrun.md) |  |  |
| `c_commissionline_id` | numeric(10,0) |  | yes | Commission Line | [C_COMMISSIONLINE](../../../source/data-model/c/c_commissionline.md) |  |  |
| `convertedamt` | numeric |  | yes | Converted Amount |  |  |  |
| `actualqty` | numeric |  | yes | Actual Quantity |  |  |  |
| `commissionamt` | numeric |  | yes | Commission Amount |  |  |  |
| `c_commissionamt_uu` | character varying(36) |  |  | C_CommissionAmt_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_commissionamt.c_commissionamt_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_COMMISSIONLINE](../../../source/data-model/c/c_commissionline.md) | c_commissionamt.c_commissionline_id → c_commissionline.c_commissionline_id | NO ACTION |
| [C_COMMISSIONRUN](../../../source/data-model/c/c_commissionrun.md) | c_commissionamt.c_commissionrun_id → c_commissionrun.c_commissionrun_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_COMMISSIONDETAIL](../../../source/data-model/c/c_commissiondetail.md) | c_commissiondetail.c_commissionamt_id → c_commissionamt.c_commissionamt_id | CASCADE |

```mermaid
erDiagram
  C_COMMISSIONAMT ||--o{ C_COMMISSIONDETAIL : ""
  C_COMMISSIONLINE ||--o{ C_COMMISSIONAMT : ""
  C_COMMISSIONRUN ||--o{ C_COMMISSIONAMT : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| routine | `rv_commissionrundetail` | read |  |  |

## Schema history

9 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_COMMISSIONAMT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_commissionamt.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
