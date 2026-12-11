---
title: "C_INVOICEPAYSCHEDULE"
order: 98
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8e778a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_INVOICEPAYSCHEDULE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_InvoicePaySchedule`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_invoicepayschedule_id` | numeric(10,0) | PK | yes | Invoice Payment Schedule |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_invoice_id` | numeric(10,0) |  | yes | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_payschedule_id` | numeric(10,0) |  |  | Payment Schedule | [C_PAYSCHEDULE](../../../source/data-model/c/c_payschedule.md) |  |  |
| `duedate` | timestamp without time zone |  | yes | Due Date |  |  |  |
| `dueamt` | numeric |  | yes | Amount due |  |  |  |
| `discountdate` | timestamp without time zone |  | yes | Discount Date |  |  |  |
| `discountamt` | numeric |  | yes | Discount Amount |  |  |  |
| `isvalid` | character(1) |  | yes | Valid |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `c_invoicepayschedule_uu` | character varying(36) |  |  | C_InvoicePaySchedule_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_invoicepayschedule.c_invoicepayschedule_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoicepayschedule.c_invoicepayschedule_isvalid_check` | `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoicepayschedule.c_invoice_id → c_invoice.c_invoice_id | CASCADE |
| [C_PAYSCHEDULE](../../../source/data-model/c/c_payschedule.md) | c_invoicepayschedule.c_payschedule_id → c_payschedule.c_payschedule_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_DUNNINGRUNLINE](../../../source/data-model/c/c_dunningrunline.md) | c_dunningrunline.c_invoicepayschedule_id → c_invoicepayschedule.c_invoicepayschedule_id | NO ACTION |

```mermaid
erDiagram
  C_INVOICE ||--o{ C_INVOICEPAYSCHEDULE : ""
  C_INVOICEPAYSCHEDULE ||--o{ C_DUNNINGRUNLINE : ""
  C_PAYSCHEDULE ||--o{ C_INVOICEPAYSCHEDULE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | [InvoiceopenToDate](../../../source/logic/invoiceopentodate.md) | read |  |  |
| routine | `c_invoice_v` | read |  |  |
| routine | [invoiceDiscount](../../../source/logic/invoicediscount.md) | read |  |  |
| routine | [invoiceOpen](../../../source/logic/invoiceopen.md) | read |  |  |
| routine | [invoiceopen](../../../source/logic/invoiceopen.md) | read |  |  |
| routine | `rv_bpartneropen` | read |  |  |
| routine | `rv_openitem` | read |  |  |
| routine | `rv_openitemtodate` | read |  |  |

## Schema history

9 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_INVOICEPAYSCHEDULE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_invoicepayschedule.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
