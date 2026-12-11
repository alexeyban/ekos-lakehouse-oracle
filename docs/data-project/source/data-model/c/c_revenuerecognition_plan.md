---
title: "C_REVENUERECOGNITION_PLAN"
order: 153
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d94d02
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_REVENUERECOGNITION_PLAN

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RevenueRecognition_Plan`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_revenuerecognition_plan_id` | numeric(10,0) | PK | yes | Revenue Recognition Plan |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `c_revenuerecognition_id` | numeric(10,0) |  | yes | Revenue Recognition | [C_REVENUERECOGNITION](../../../source/data-model/c/c_revenuerecognition.md) |  |  |
| `c_invoiceline_id` | numeric(10,0) |  | yes | Invoice Line | [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  |
| `unearnedrevenue_acct` | numeric(10,0) |  | yes | Unearned Revenue |  |  |  |
| `p_revenue_acct` | numeric(10,0) |  | yes | Product Revenue |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `totalamt` | numeric |  | yes | Total Amount |  |  |  |
| `recognizedamt` | numeric |  | yes | Recognized Amount |  |  |  |
| `c_revenuerecognition_plan_uu` | character varying(36) |  |  | C_RevenueRecognition_Plan_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_revenuerecognition_plan.c_revenuerecognition_plan_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_revenuerecognition_plan.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_revenuerecognition_plan.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_revenuerecognition_plan.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_REVENUERECOGNITION](../../../source/data-model/c/c_revenuerecognition.md) | c_revenuerecognition_plan.c_revenuerecognition_id → c_revenuerecognition.c_revenuerecognition_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_revenuerecognition_plan.p_revenue_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_REVENUERECOGNITION_RUN](../../../source/data-model/c/c_revenuerecognition_run.md) | c_revenuerecognition_run.c_revenuerecognition_plan_id → c_revenuerecognition_plan.c_revenuerecognition_plan_id | NO ACTION |
| [C_SERVICELEVEL](../../../source/data-model/c/c_servicelevel.md) | c_servicelevel.c_revenuerecognition_plan_id → c_revenuerecognition_plan.c_revenuerecognition_plan_id | NO ACTION |

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ C_REVENUERECOGNITION_PLAN : ""
  C_CURRENCY ||--o{ C_REVENUERECOGNITION_PLAN : ""
  C_INVOICELINE ||--o{ C_REVENUERECOGNITION_PLAN : ""
  C_REVENUERECOGNITION ||--o{ C_REVENUERECOGNITION_PLAN : ""
  C_REVENUERECOGNITION_PLAN ||--o{ C_REVENUERECOGNITION_RUN : ""
  C_REVENUERECOGNITION_PLAN ||--o{ C_SERVICELEVEL : ""
  C_VALIDCOMBINATION ||--o{ C_REVENUERECOGNITION_PLAN : ""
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
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_REVENUERECOGNITION_PLAN_UU | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_revenuerecognition_plan.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
