---
title: "Partners, orders, invoices and payments"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.b905ed
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Partners, orders, invoices and payments

The partners, orders, invoices and payments area groups 15 core entities described in this guide; 165 other business table(s) of the area are in the reference.

## Core entities

- [Invoice](../../guide/entities/c_invoice.md) — 72 column(s)
- [Order](../../guide/entities/c_order.md) — 92 column(s)
- [Business Partner](../../guide/entities/c_bpartner.md) — 74 column(s)
- [Deposit Batch](../../guide/entities/c_depositbatch.md) — 22 column(s)
- [Sales Order Line](../../guide/entities/c_orderline.md) — 59 column(s)
- [Region](../../guide/entities/c_region.md) — 13 column(s)
- [Bank Statement](../../guide/entities/c_bankstatement.md) — 33 column(s)
- [Cash Journal](../../guide/entities/c_cash.md) — 30 column(s)
- [Payment](../../guide/entities/c_payment.md) — 102 column(s)
- [Project Issue](../../guide/entities/c_projectissue.md) — 27 column(s)
- [Bank Transfer](../../guide/entities/c_banktransfer.md) — 34 column(s)
- [Allocation](../../guide/entities/c_allocationhdr.md) — 25 column(s)
- [Project](../../guide/entities/c_project.md) — 48 column(s)
- [Payment Selection](../../guide/entities/c_payselection.md) — 20 column(s)
- [Commission](../../guide/entities/c_commission.md) — 21 column(s)

```mermaid
flowchart LR
  C_INVOICE["Invoice"]
  C_ORDER["Order"]
  C_BPARTNER["Business Partner"]
  C_DEPOSITBATCH["Deposit Batch"]
  C_ORDERLINE["Sales Order Line"]
  C_REGION["Region"]
  C_BANKSTATEMENT["Bank Statement"]
  C_CASH["Cash Journal"]
  C_PAYMENT["Payment"]
  C_BPARTNER --> C_INVOICE
  C_BPARTNER --> C_ORDER
  C_BPARTNER --> C_ORDERLINE
  C_BPARTNER --> C_PAYMENT
  C_DEPOSITBATCH --> C_PAYMENT
  C_INVOICE --> C_PAYMENT
  C_ORDER --> C_INVOICE
  C_ORDER --> C_ORDERLINE
  C_ORDER --> C_PAYMENT
  C_PAYMENT --> C_INVOICE
  C_PAYMENT --> C_ORDER
```

An arrow points from a record to the records that refer to it.

## Other tables (tier 2 and 3)

The area's every table, with its columns and keys: [Partners, orders, invoices and payments](../../source/data-model/c/index.md).
