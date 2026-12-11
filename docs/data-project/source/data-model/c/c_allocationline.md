---
title: "C_ALLOCATIONLINE"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5e6a72
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_ALLOCATIONLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AllocationLine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_allocationline_id` | numeric(10,0) | PK | yes | Allocation Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `allocationno` | numeric(10,0) |  |  |  |  |  |  |
| `datetrx` | timestamp without time zone |  |  | Transaction Date |  |  |  |
| `ismanual` | character(1) |  |  | Manual |  |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `c_cashline_id` | numeric(10,0) |  |  | Cash Journal Line | [C_CASHLINE](../../../source/data-model/c/c_cashline.md) |  |  |
| `amount` | numeric |  | yes | Amount |  |  |  |
| `discountamt` | numeric |  | yes | Discount Amount |  |  |  |
| `writeoffamt` | numeric |  | yes | Write-off Amount |  |  |  |
| `overunderamt` | numeric |  |  | Over/Under Payment |  |  |  |
| `c_allocationhdr_id` | numeric(10,0) |  | yes | Allocation | [C_ALLOCATIONHDR](../../../source/data-model/c/c_allocationhdr.md) |  |  |
| `c_allocationline_uu` | character varying(36) |  |  | C_AllocationLine_UU |  |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `c_banktransfer_id` | numeric(10,0) |  |  | Bank Transfer | [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_allocationline.c_allocationline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_allocationline.c_allocationline_ismanual_check` | `ismanual = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ALLOCATIONHDR](../../../source/data-model/c/c_allocationhdr.md) | c_allocationline.c_allocationhdr_id → c_allocationhdr.c_allocationhdr_id | NO ACTION |
| [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) | c_allocationline.c_banktransfer_id → c_banktransfer.c_banktransfer_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_allocationline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CASHLINE](../../../source/data-model/c/c_cashline.md) | c_allocationline.c_cashline_id → c_cashline.c_cashline_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_allocationline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_allocationline.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_allocationline.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_allocationline.c_payment_id → c_payment.c_payment_id | NO ACTION |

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | [InvoiceopenToDate](../../../source/logic/invoiceopentodate.md) | read |  |  |
| routine | [InvoicepaidToDate](../../../source/logic/invoicepaidtodate.md) | read |  |  |
| routine | [invoiceOpen](../../../source/logic/invoiceopen.md) | read |  |  |
| routine | [invoicePaid](../../../source/logic/invoicepaid.md) | read |  |  |
| routine | [invoiceopen](../../../source/logic/invoiceopen.md) | read |  |  |
| routine | [paymentAllocated](../../../source/logic/paymentallocated.md) | read |  |  |
| routine | [paymentAvailable](../../../source/logic/paymentavailable.md) | read |  |  |
| routine | `rv_allocation` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_allocationline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
