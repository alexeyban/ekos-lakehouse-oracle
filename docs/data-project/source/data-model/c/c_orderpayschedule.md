---
title: "C_ORDERPAYSCHEDULE"
order: 115
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4bc075
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ORDERPAYSCHEDULE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_OrderPaySchedule`, access level 1 - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) | yes |  | Order |
| `c_orderpayschedule_id` | Order Payment Schedule | numeric(10,0) | PK | yes |  | Order Payment Schedule |
| `c_payschedule_id` | Payment Schedule | numeric(10,0) | → [C_PAYSCHEDULE](../../../source/data-model/c/c_payschedule.md) |  |  | Payment Schedule Template; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `discountamt` | Discount Amount | numeric |  | yes |  | Calculated amount of discount |
| `discountdate` | Discount Date | timestamp without time zone |  | yes |  | Last Date for payments with discount |
| `dueamt` | Amount due | numeric |  | yes |  | Amount of the payment due |
| `duedate` | Due Date | timestamp without time zone |  | yes |  | Date when the payment is due |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isvalid` | Valid | character(1) |  | yes | `Y` yes, `N` no | Element is valid |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now; default `NULL::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_orderpayschedule_uu` | C_OrderPaySchedule_UU | character varying(36) |  |  |  | C_OrderPaySchedule_UU; default `NULL::character varying` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_orderpayschedule.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
