---
title: "C_RECURRING_RUN"
order: 148
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.42f455
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_RECURRING_RUN

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Recurring_Run`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_recurring_run_id` | numeric(10,0) | PK | yes | Recurring Run |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `gl_journalbatch_id` | numeric(10,0) |  |  | Journal Batch | [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) |  |  |
| `c_recurring_id` | numeric(10,0) |  | yes | Recurring | [C_RECURRING](../../../source/data-model/c/c_recurring.md) |  |  |
| `datedoc` | timestamp without time zone |  |  | Document Date |  |  |  |
| `c_recurring_run_uu` | character varying(36) |  |  | C_Recurring_Run_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_recurring_run.c_recurring_run_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_recurring_run.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_recurring_run.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_recurring_run.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_recurring_run.c_project_id → c_project.c_project_id | NO ACTION |
| [C_RECURRING](../../../source/data-model/c/c_recurring.md) | c_recurring_run.c_recurring_id → c_recurring.c_recurring_id | NO ACTION |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | c_recurring_run.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_INVOICE ||--o{ C_RECURRING_RUN : ""
  C_ORDER ||--o{ C_RECURRING_RUN : ""
  C_PAYMENT ||--o{ C_RECURRING_RUN : ""
  C_PROJECT ||--o{ C_RECURRING_RUN : ""
  C_RECURRING ||--o{ C_RECURRING_RUN : ""
  GL_JOURNALBATCH ||--o{ C_RECURRING_RUN : ""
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

47 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-06-20T09:17 | iD12 | `add_constraint` |  | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `drop_constraint` |  | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `modify_column` | C_Project_ID | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `modify_column` | C_Invoice_ID | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `modify_column` | C_Order_ID | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `modify_column` | C_Project_ID | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `modify_column` | C_Payment_ID | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `add_constraint` |  | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `drop_constraint` |  | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `modify_column` | GL_JournalBatch_ID | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `drop_constraint` |  | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `add_constraint` |  | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `drop_constraint` |  | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `add_constraint` |  | IDEMPIERE-6591 |
| 2025-06-20T09:17 | iD12 | `modify_column` | C_Payment_ID | IDEMPIERE-6591 |

## Notes

<!-- ekos:manual id="table.c_recurring_run.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
