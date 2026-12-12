---
title: "C_PROJECTTASK"
order: 143
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e6d3cc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PROJECTTASK

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_ProjectTask`, access level 3 - Client - Org.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_projecttask_id` | Project Task | numeric(10,0) | PK | yes | Actual Project Task in a Phase |
| `c_task_id` | Standard Task | numeric(10,0) | → [C_TASK](../../../source/data-model/c/c_task.md) |  | Standard Project Type Task |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `seqno` | Sequence | numeric(10,0) |  | yes | Method of ordering records; lowest number comes first |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item |
| `c_projectphase_id` | Project Phase | numeric(10,0) | → [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | yes | Phase of a Project |
| `qty` | Quantity | numeric |  |  | Quantity; default `0` |
| `projinvoicerule` | Invoice Rule | character(1) |  |  | Invoice Rule for the project |
| `plannedamt` | Planned Amount | numeric |  | yes | Planned amount for this project; default `0` |
| `committedamt` | Committed Amount | numeric |  | yes | The (legal) commitment amount; default `0` |
| `c_projecttask_uu` | C_ProjectTask_UU | character varying(36) |  |  | C_ProjectTask_UU; default `NULL::character varying` |

values is given for 2 of 20 rows only: `isactive` (`Y` yes, `N` no); `projinvoicerule` (`-` None, `C` Committed Amount, `P` Product  Quantity, [2 more](#codes)).

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | c_projecttask.c_projectphase_id → c_projectphase.c_projectphase_id | CASCADE |
| [C_TASK](../../../source/data-model/c/c_task.md) | c_projecttask.c_task_id → c_task.c_task_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_projecttask.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_cashplanline.c_projecttask_id → c_projecttask.c_projecttask_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.c_projecttask_id → c_projecttask.c_projecttask_id | SET NULL |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.c_projecttask_id → c_projecttask.c_projecttask_id | SET NULL |
| [C_PROJECTLINE](../../../source/data-model/c/c_projectline.md) | c_projectline.c_projecttask_id → c_projecttask.c_projecttask_id | SET NULL |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.c_projecttask_id → c_projecttask.c_projecttask_id | SET NULL |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.c_projecttask_id → c_projecttask.c_projecttask_id | NO ACTION |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.c_projecttask_id → c_projecttask.c_projecttask_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.c_projecttask_id → c_projecttask.c_projecttask_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.c_projecttask_id → c_projecttask.c_projecttask_id | NO ACTION |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) | s_timeexpenseline.c_projecttask_id → c_projecttask.c_projecttask_id | NO ACTION |

```mermaid
erDiagram
  C_PROJECTPHASE ||--o{ C_PROJECTTASK : ""
  C_PROJECTTASK ||--o{ C_CASHPLANLINE : ""
  C_PROJECTTASK ||--o{ C_INVOICELINE : ""
  C_PROJECTTASK ||--o{ C_ORDERLINE : ""
  C_PROJECTTASK ||--o{ C_PROJECTLINE : ""
  C_PROJECTTASK ||--o{ FACT_ACCT : ""
  C_PROJECTTASK ||--o{ FACT_ACCT_SUMMARY : ""
  C_PROJECTTASK ||--o{ HR_MOVEMENT : ""
  C_PROJECTTASK ||--o{ M_INOUTLINE : ""
  C_PROJECTTASK ||--o{ M_PRODUCTION : ""
  C_PROJECTTASK ||--o{ S_TIMEEXPENSELINE : ""
  C_TASK ||--o{ C_PROJECTTASK : ""
  M_PRODUCT ||--o{ C_PROJECTTASK : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `PROJINVOICERULE` | `-` | None |
| `PROJINVOICERULE` | `C` | Committed Amount |
| `PROJINVOICERULE` | `P` | Product  Quantity |
| `PROJINVOICERULE` | `T` | Time&amp;Material |
| `PROJINVOICERULE` | `c` | Time&amp;Material max Committed |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.ProjInvoiceRule.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_projecttask.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
