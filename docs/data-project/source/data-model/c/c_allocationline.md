---
title: "C_ALLOCATIONLINE"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.087626
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ALLOCATIONLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AllocationLine`, access level 1 - Org.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_allocationline_id` | Allocation Line | numeric(10,0) | PK | yes | Allocation Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `allocationno` |  | numeric(10,0) |  |  |  |
| `datetrx` | Transaction Date | timestamp without time zone |  |  | Transaction Date |
| `ismanual` | Manual | character(1) |  |  | This is a manual process; default `'N'::bpchar` |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  | Invoice Identifier |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  | Identifies a Business Partner |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  | Order |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  | Payment identifier |
| `c_cashline_id` | Cash Journal Line | numeric(10,0) | → [C_CASHLINE](../../../source/data-model/c/c_cashline.md) |  | Cash Journal Line |
| `amount` | Amount | numeric |  | yes | Amount in a defined currency; default `0` |
| `discountamt` | Discount Amount | numeric |  | yes | Calculated amount of discount; default `0` |
| `writeoffamt` | Write-off Amount | numeric |  | yes | Amount to write-off; default `0` |
| `overunderamt` | Over/Under Payment | numeric |  |  | Over-Payment (unallocated) or Under-Payment (partial payment) Amount; default `0` |
| `c_allocationhdr_id` | Allocation | numeric(10,0) | → [C_ALLOCATIONHDR](../../../source/data-model/c/c_allocationhdr.md) | yes | Payment allocation |
| `c_allocationline_uu` | C_AllocationLine_UU | character varying(36) |  |  | C_AllocationLine_UU; default `NULL::character varying` |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  | Additional document charges; default `NULL::numeric` |
| `c_banktransfer_id` | Bank Transfer | numeric(10,0) | → [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) |  | Bank Transfer; default `NULL::numeric` |

values is given for 2 of 24 rows only: `isactive` (`Y` yes, `N` no); `ismanual` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_allocationline.c_allocationline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_allocationline.c_allocationline_ismanual_check` | `ismanual = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 8 rows).

| table | columns |
|---|---|
| [C_ALLOCATIONHDR](../../../source/data-model/c/c_allocationhdr.md) | c_allocationline.c_allocationhdr_id → c_allocationhdr.c_allocationhdr_id |
| [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) | c_allocationline.c_banktransfer_id → c_banktransfer.c_banktransfer_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_allocationline.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_CASHLINE](../../../source/data-model/c/c_cashline.md) | c_allocationline.c_cashline_id → c_cashline.c_cashline_id |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_allocationline.c_charge_id → c_charge.c_charge_id |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_allocationline.c_invoice_id → c_invoice.c_invoice_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_allocationline.c_order_id → c_order.c_order_id |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_allocationline.c_payment_id → c_payment.c_payment_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PAYMENTALLOCATE](../../../source/data-model/c/c_paymentallocate.md) | c_paymentallocate.c_allocationline_id → c_allocationline.c_allocationline_id | SET NULL |
| [C_TAXDECLARATIONLINE](../../../source/data-model/c/c_taxdeclarationline.md) | c_taxdeclarationline.c_allocationline_id → c_allocationline.c_allocationline_id | NO ACTION |

```mermaid
erDiagram
  C_ALLOCATIONHDR ||--o{ C_ALLOCATIONLINE : ""
  C_ALLOCATIONLINE ||--o{ C_PAYMENTALLOCATE : ""
  C_ALLOCATIONLINE ||--o{ C_TAXDECLARATIONLINE : ""
  C_BANKTRANSFER ||--o{ C_ALLOCATIONLINE : ""
  C_BPARTNER ||--o{ C_ALLOCATIONLINE : ""
  C_CASHLINE ||--o{ C_ALLOCATIONLINE : ""
  C_CHARGE ||--o{ C_ALLOCATIONLINE : ""
  C_INVOICE ||--o{ C_ALLOCATIONLINE : ""
  C_ORDER ||--o{ C_ALLOCATIONLINE : ""
  C_PAYMENT ||--o{ C_ALLOCATIONLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 10 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| routine | [InvoiceopenToDate](../../../source/logic/invoiceopentodate.md) |
| routine | [InvoicepaidToDate](../../../source/logic/invoicepaidtodate.md) |
| routine | [invoiceOpen](../../../source/logic/invoiceopen.md) |
| routine | [invoicePaid](../../../source/logic/invoicepaid.md) |
| routine | [invoiceopen](../../../source/logic/invoiceopen.md) |
| routine | [paymentAllocated](../../../source/logic/paymentallocated.md) |
| routine | [paymentAvailable](../../../source/logic/paymentavailable.md) |
| routine | `rv_allocation` |

## Schema history

23 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-04-05T03:00 | iD10 | `add_column` | C_BankTransfer_ID | IDEMPIERE-5088 |
| 2022-04-05T03:00 | iD10 | `add_column` | C_BankTransfer_ID | IDEMPIERE-5088 |
| 2022-04-05T03:00 | iD10 | `add_constraint` |  | IDEMPIERE-5088 |
| 2022-04-05T03:00 | iD10 | `add_constraint` |  | IDEMPIERE-5088 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_allocationline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
