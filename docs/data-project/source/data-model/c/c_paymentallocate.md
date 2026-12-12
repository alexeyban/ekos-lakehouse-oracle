---
title: "C_PAYMENTALLOCATE"
order: 120
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4b051d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PAYMENTALLOCATE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaymentAllocate`, access level 1 - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_paymentallocate_id` | Allocate Payment | numeric(10,0) | PK | yes | Allocate Payment to Invoices |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) | yes | Payment identifier |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) | yes | Invoice Identifier |
| `amount` | Amount | numeric |  | yes | Amount in a defined currency; default `0` |
| `discountamt` | Discount Amount | numeric |  | yes | Calculated amount of discount; default `0` |
| `writeoffamt` | Write-off Amount | numeric |  | yes | Amount to write-off; default `0` |
| `overunderamt` | Over/Under Payment | numeric |  | yes | Over-Payment (unallocated) or Under-Payment (partial payment) Amount; default `0` |
| `invoiceamt` | Invoice Amt | numeric |  |  | Invoice Amt; default `0` |
| `c_allocationline_id` | Allocation Line | numeric(10,0) | → [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) |  | Allocation Line |
| `c_paymentallocate_uu` | C_PaymentAllocate_UU | character varying(36) |  |  | C_PaymentAllocate_UU; default `NULL::character varying` |

values is given for 1 of 17 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_paymentallocate.c_paymentallocate_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) | c_paymentallocate.c_allocationline_id → c_allocationline.c_allocationline_id | SET NULL |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_paymentallocate.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_paymentallocate.c_payment_id → c_payment.c_payment_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ALLOCATIONLINE ||--o{ C_PAYMENTALLOCATE : ""
  C_INVOICE ||--o{ C_PAYMENTALLOCATE : ""
  C_PAYMENT ||--o{ C_PAYMENTALLOCATE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

11 change(s); the latest:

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
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_PAYMENTALLOCATE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_paymentallocate.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
