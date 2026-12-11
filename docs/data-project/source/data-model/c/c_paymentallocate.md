---
title: "C_PAYMENTALLOCATE"
order: 120
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b6ee5c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PAYMENTALLOCATE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaymentAllocate`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_paymentallocate_id` | numeric(10,0) | PK | yes | Allocate Payment |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_payment_id` | numeric(10,0) |  | yes | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `c_invoice_id` | numeric(10,0) |  | yes | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `amount` | numeric |  | yes | Amount |  |  |  |
| `discountamt` | numeric |  | yes | Discount Amount |  |  |  |
| `writeoffamt` | numeric |  | yes | Write-off Amount |  |  |  |
| `overunderamt` | numeric |  | yes | Over/Under Payment |  |  |  |
| `invoiceamt` | numeric |  |  | Invoice Amt |  |  |  |
| `c_allocationline_id` | numeric(10,0) |  |  | Allocation Line | [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) |  |  |
| `c_paymentallocate_uu` | character varying(36) |  |  | C_PaymentAllocate_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.c_paymentallocate.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
