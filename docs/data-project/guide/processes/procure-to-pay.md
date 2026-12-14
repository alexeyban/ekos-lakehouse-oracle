---
title: "Procure to pay"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.37bd4b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Procure to pay

Procure to pay: how one document leads to the next, from requisition (`m_requisition`) to accounting Fact (`fact_acct`), step by step, and the marts that measure it. It follows the purchase side (`ISSOTRX = N`).

**The chain:** Requisition (`m_requisition`) → Order (`c_order`) → Shipment/Receipt (`m_inout`) → Invoice (`c_invoice`) → Payment (`c_payment`) → Allocation (`c_allocationhdr`) → Accounting Fact (`fact_acct`)

```mermaid
flowchart LR
  M_REQUISITION["Requisition"]
  C_ORDER["Order"]
  M_INOUT["Shipment/Receipt"]
  C_INVOICE["Invoice"]
  C_PAYMENT["Payment"]
  C_ALLOCATIONHDR["Allocation"]
  FACT_ACCT["Accounting Fact"]
  M_REQUISITION --> C_ORDER
  C_ORDER --> M_INOUT
  M_INOUT --> C_INVOICE
  C_INVOICE --> C_PAYMENT
  C_PAYMENT --> C_ALLOCATIONHDR
  C_ALLOCATIONHDR --> FACT_ACCT
```

## Steps

1. **Requisition** (`m_requisition`): where the flow starts. Each one names its User/Contact, document type, price list and warehouse. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/m_requisition.md).
2. **Order** (`c_order`): follows the requisition; no declared reference joins them (the application links them). Each one names its organization, [business partner](../../guide/entities/c_bpartner.md), partner location, currency, document type, payment term, price list and warehouse. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/c_order.md).
3. **Shipment/Receipt** (`m_inout`): created from the order it refers to (`c_order_id`). Each one names its organization, [business partner](../../guide/entities/c_bpartner.md), partner location, document type and warehouse. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/m_inout.md).
4. **Invoice** (`c_invoice`): the Shipment/Receipt refers to it. Each one names its organization, [business partner](../../guide/entities/c_bpartner.md), partner location, currency, document type, payment term and price list. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/c_invoice.md).
5. **Payment** (`c_payment`): created from the invoice it refers to (`c_invoice_id`). Each one names its organization, currency and document type. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/c_payment.md).
6. **Allocation** (`c_allocationhdr`): follows the payment; no declared reference joins them (the application links them). Each one names its currency. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/c_allocationhdr.md).
7. **Accounting Fact** (`fact_acct`): follows the allocation; no declared reference joins them (the application links them). Each one names its tenant, organization, table, accounting schema, currency and account element.

## Measured by

The mart(s) [gold__category_region_sales](../../target/gold/marts/category_region_sales.md), [gold__invoices_by_month](../../target/gold/marts/invoices_by_month.md), [gold__orders_per_customer](../../target/gold/marts/orders_per_customer.md), [gold__sales_by_month](../../target/gold/marts/sales_by_month.md) read tables of this flow.
