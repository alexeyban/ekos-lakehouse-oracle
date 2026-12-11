---
title: "C_PROJECTTASK"
order: 143
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4cab97
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PROJECTTASK

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_ProjectTask`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_projecttask_id` | numeric(10,0) | PK | yes | Project Task |  |  |  |
| `c_task_id` | numeric(10,0) |  |  | Standard Task | [C_TASK](../../../source/data-model/c/c_task.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `c_projectphase_id` | numeric(10,0) |  | yes | Project Phase | [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  |
| `qty` | numeric |  |  | Quantity |  |  |  |
| `projinvoicerule` | character(1) |  |  | Invoice Rule |  |  |  |
| `plannedamt` | numeric |  | yes | Planned Amount |  |  |  |
| `committedamt` | numeric |  | yes | Committed Amount |  |  |  |
| `c_projecttask_uu` | character varying(36) |  |  | C_ProjectTask_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.c_projecttask.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
