---
title: "C_ORDERPAYSCHEDULE"
order: 115
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7a7b97
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_ORDERPAYSCHEDULE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_OrderPaySchedule`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_order_id` | numeric(10,0) |  | yes | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `c_orderpayschedule_id` | numeric(10,0) | PK | yes | Order Payment Schedule |  |  |  |
| `c_payschedule_id` | numeric(10,0) |  |  | Payment Schedule | [C_PAYSCHEDULE](../../../source/data-model/c/c_payschedule.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `discountamt` | numeric |  | yes | Discount Amount |  |  |  |
| `discountdate` | timestamp without time zone |  | yes | Discount Date |  |  |  |
| `dueamt` | numeric |  | yes | Amount due |  |  |  |
| `duedate` | timestamp without time zone |  | yes | Due Date |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isvalid` | character(1) |  | yes | Valid |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_orderpayschedule_uu` | character varying(36) |  |  | C_OrderPaySchedule_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_orderpayschedule.c_orderpayschedule_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_orderpayschedule.c_orderpayschedule_isvalid_check` | `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_orderpayschedule.c_orderpayschedule_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_orderpayschedule.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PAYSCHEDULE](../../../source/data-model/c/c_payschedule.md) | c_orderpayschedule.c_payschedule_id → c_payschedule.c_payschedule_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ORDER ||--o{ C_ORDERPAYSCHEDULE : ""
  C_PAYSCHEDULE ||--o{ C_ORDERPAYSCHEDULE : ""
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

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_ORDERPAYSCHEDULE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

## Notes

<!-- ekos:manual id="table.c_orderpayschedule.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
