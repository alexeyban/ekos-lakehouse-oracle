---
title: "C_RECURRING_RUN"
order: 148
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.292952
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_RECURRING_RUN

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Recurring_Run`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_recurring_run_id` | Recurring Run | numeric(10,0) | PK | yes | Recurring Document Run |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  | Payment identifier |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  | Order |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  | Invoice Identifier |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  | Financial Project |
| `gl_journalbatch_id` | Journal Batch | numeric(10,0) | → [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) |  | General Ledger Journal Batch |
| `c_recurring_id` | Recurring | numeric(10,0) | → [C_RECURRING](../../../source/data-model/c/c_recurring.md) | yes | Recurring Document |
| `datedoc` | Document Date | timestamp without time zone |  |  | Date of the Document |
| `c_recurring_run_uu` | C_Recurring_Run_UU | character varying(36) |  |  | C_Recurring_Run_UU; default `NULL::character varying` |

values is given for 1 of 16 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_recurring_run.c_recurring_run_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_recurring_run.c_invoice_id → c_invoice.c_invoice_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_recurring_run.c_order_id → c_order.c_order_id |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_recurring_run.c_payment_id → c_payment.c_payment_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_recurring_run.c_project_id → c_project.c_project_id |
| [C_RECURRING](../../../source/data-model/c/c_recurring.md) | c_recurring_run.c_recurring_id → c_recurring.c_recurring_id |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | c_recurring_run.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id |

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

release: iD12 (all 15 rows).

tickets: IDEMPIERE-6591 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2025-06-20T09:17 | `add_constraint` |  |
| 2025-06-20T09:17 | `drop_constraint` |  |
| 2025-06-20T09:17 | `modify_column` | C_Project_ID |
| 2025-06-20T09:17 | `modify_column` | C_Invoice_ID |
| 2025-06-20T09:17 | `modify_column` | C_Order_ID |
| 2025-06-20T09:17 | `modify_column` | C_Project_ID |
| 2025-06-20T09:17 | `modify_column` | C_Payment_ID |
| 2025-06-20T09:17 | `add_constraint` |  |
| 2025-06-20T09:17 | `drop_constraint` |  |
| 2025-06-20T09:17 | `modify_column` | GL_JournalBatch_ID |
| 2025-06-20T09:17 | `drop_constraint` |  |
| 2025-06-20T09:17 | `add_constraint` |  |
| 2025-06-20T09:17 | `drop_constraint` |  |
| 2025-06-20T09:17 | `add_constraint` |  |
| 2025-06-20T09:17 | `modify_column` | C_Payment_ID |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_recurring_run.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
