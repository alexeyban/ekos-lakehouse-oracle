---
title: "C_INVOICEPAYSCHEDULE"
order: 98
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ae785a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_INVOICEPAYSCHEDULE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_InvoicePaySchedule`, access level 1 - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_invoicepayschedule_id` | Invoice Payment Schedule | numeric(10,0) | PK | yes |  | Invoice Payment Schedule |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) | yes |  | Invoice Identifier |
| `c_payschedule_id` | Payment Schedule | numeric(10,0) | → [C_PAYSCHEDULE](../../../source/data-model/c/c_payschedule.md) |  |  | Payment Schedule Template |
| `duedate` | Due Date | timestamp without time zone |  | yes |  | Date when the payment is due |
| `dueamt` | Amount due | numeric |  | yes |  | Amount of the payment due; default `0` |
| `discountdate` | Discount Date | timestamp without time zone |  | yes |  | Last Date for payments with discount |
| `discountamt` | Discount Amount | numeric |  | yes |  | Calculated amount of discount; default `0` |
| `isvalid` | Valid | character(1) |  | yes | `Y` yes, `N` no | Element is valid; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `c_invoicepayschedule_uu` | C_InvoicePaySchedule_UU | character varying(36) |  |  |  | C_InvoicePaySchedule_UU; default `NULL::character varying` |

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

declared: read (all 10 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| routine | [InvoiceopenToDate](../../../source/logic/invoiceopentodate.md) |
| routine | `c_invoice_v` |
| routine | [invoiceDiscount](../../../source/logic/invoicediscount.md) |
| routine | [invoiceOpen](../../../source/logic/invoiceopen.md) |
| routine | [invoiceopen](../../../source/logic/invoiceopen.md) |
| routine | `rv_bpartneropen` |
| routine | `rv_openitem` |
| routine | `rv_openitemtodate` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_invoicepayschedule.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
