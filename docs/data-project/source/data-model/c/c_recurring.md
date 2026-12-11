---
title: "C_RECURRING"
order: 146
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.390c73
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_RECURRING

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Recurring`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_recurring_id` | numeric(10,0) | PK | yes | Recurring |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `recurringtype` | character(1) |  | yes | Recurring Type |  |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `gl_journalbatch_id` | numeric(10,0) |  |  | Journal Batch | [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) |  |  |
| `frequencytype` | character(1) |  | yes | Frequency Type |  |  |  |
| `runsmax` | numeric(10,0) |  | yes | Maximum Runs |  |  |  |
| `runsremaining` | numeric(10,0) |  | yes | Remaining Runs |  |  |  |
| `datelastrun` | timestamp without time zone |  |  | Date Last Run |  |  |  |
| `datenextrun` | timestamp without time zone |  |  | Date Next Run |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `frequency` | numeric(10,0) |  |  | Frequency |  |  |  |
| `c_recurring_uu` | character varying(36) |  |  | C_Recurring_UU |  |  |  |
| `c_recurringgroup_id` | numeric(10,0) |  |  | Recurring Group | [C_RECURRINGGROUP](../../../source/data-model/c/c_recurringgroup.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_recurring.c_recurring_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_recurring.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_recurring.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_recurring.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_recurring.c_project_id → c_project.c_project_id | NO ACTION |
| [C_RECURRINGGROUP](../../../source/data-model/c/c_recurringgroup.md) | c_recurring.c_recurringgroup_id → c_recurringgroup.c_recurringgroup_id | NO ACTION |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | c_recurring.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_RECURRING_RUN](../../../source/data-model/c/c_recurring_run.md) | c_recurring_run.c_recurring_id → c_recurring.c_recurring_id | NO ACTION |

```mermaid
erDiagram
  C_INVOICE ||--o{ C_RECURRING : ""
  C_ORDER ||--o{ C_RECURRING : ""
  C_PAYMENT ||--o{ C_RECURRING : ""
  C_PROJECT ||--o{ C_RECURRING : ""
  C_RECURRING ||--o{ C_RECURRING_RUN : ""
  C_RECURRINGGROUP ||--o{ C_RECURRING : ""
  GL_JOURNALBATCH ||--o{ C_RECURRING : ""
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
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

30 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_RECURRING_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.DateNextRun.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.c_recurring.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
