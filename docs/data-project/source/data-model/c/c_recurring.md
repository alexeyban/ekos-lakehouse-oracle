---
title: "C_RECURRING"
order: 146
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.55f81c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_RECURRING

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Recurring`, access level 3 - Client - Org.

## Columns

26 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_recurring_id` | Recurring | numeric(10,0) | PK | yes |  | Recurring Document |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `recurringtype` | Recurring Type | character(1) |  | yes | `G` GL Journal, `I` Invoice, `J` Project, [2 more](#codes) | Type of Recurring Document |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Invoice Identifier |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  | Payment identifier |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `gl_journalbatch_id` | Journal Batch | numeric(10,0) | → [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) |  |  | General Ledger Journal Batch |
| `frequencytype` | Frequency Type | character(1) |  | yes | `D` Daily, `M` Monthly, `Q` Quarterly, [1 more](#codes) | Frequency of event |
| `runsmax` | Maximum Runs | numeric(10,0) |  | yes |  | Number of recurring runs |
| `runsremaining` | Remaining Runs | numeric(10,0) |  | yes |  | Number of recurring runs remaining |
| `datelastrun` | Date Last Run | timestamp without time zone |  |  |  | Date the process was last run. |
| `datenextrun` | Date Next Run | timestamp without time zone |  |  |  | Date the process will run next |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `frequency` | Frequency | numeric(10,0) |  |  |  | Frequency of events |
| `c_recurring_uu` | C_Recurring_UU | character varying(36) |  |  |  | C_Recurring_UU; default `NULL::character varying` |
| `c_recurringgroup_id` | Recurring Group | numeric(10,0) | → [C_RECURRINGGROUP](../../../source/data-model/c/c_recurringgroup.md) |  |  | Recurring Group; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `c_recurring.c_recurring_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_recurring.c_invoice_id → c_invoice.c_invoice_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_recurring.c_order_id → c_order.c_order_id |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_recurring.c_payment_id → c_payment.c_payment_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_recurring.c_project_id → c_project.c_project_id |
| [C_RECURRINGGROUP](../../../source/data-model/c/c_recurringgroup.md) | c_recurring.c_recurringgroup_id → c_recurringgroup.c_recurringgroup_id |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | c_recurring.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id |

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `FREQUENCYTYPE` | `D` | Daily |
| `FREQUENCYTYPE` | `M` | Monthly |
| `FREQUENCYTYPE` | `Q` | Quarterly |
| `FREQUENCYTYPE` | `W` | Weekly |
| `RECURRINGTYPE` | `G` | GL Journal |
| `RECURRINGTYPE` | `I` | Invoice |
| `RECURRINGTYPE` | `J` | Project |
| `RECURRINGTYPE` | `O` | Order |
| `RECURRINGTYPE` | `P` | Payment |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_recurring.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
