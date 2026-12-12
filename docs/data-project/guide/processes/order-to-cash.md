---
title: "Order to cash"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.c61d05
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Order to cash

Order to cash: how one document leads to the next, from order (`c_order`) to accounting Fact (`fact_acct`), step by step, and the marts that measure it. It follows the sales side (`ISSOTRX = Y`).

**The chain:** Order (`c_order`) → Shipment/Receipt (`m_inout`) → Invoice (`c_invoice`) → Payment (`c_payment`) → Allocation (`c_allocationhdr`) → Accounting Fact (`fact_acct`)

```mermaid
flowchart LR
  C_ORDER["Order"]
  M_INOUT["Shipment/Receipt"]
  C_INVOICE["Invoice"]
  C_PAYMENT["Payment"]
  C_ALLOCATIONHDR["Allocation"]
  FACT_ACCT["Accounting Fact"]
  C_ORDER --> M_INOUT
  M_INOUT --> C_INVOICE
  C_INVOICE --> C_PAYMENT
  C_PAYMENT --> C_ALLOCATIONHDR
  C_ALLOCATIONHDR --> FACT_ACCT
```

## Steps

1. **Order** (`c_order`): where the flow starts. Each one names its ad org, [c bpartner](../../guide/entities/c_bpartner.md), c bpartner location, c currency, c doctype, c paymentterm, m pricelist and m warehouse. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/c_order.md).
2. **Shipment/Receipt** (`m_inout`): created from the c order it refers to (`c_order_id`). Each one names its ad org, [c bpartner](../../guide/entities/c_bpartner.md), c bpartner location, c doctype and m warehouse. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/m_inout.md).
3. **Invoice** (`c_invoice`): the m inout refers to it. Each one names its ad org, [c bpartner](../../guide/entities/c_bpartner.md), c bpartner location, c currency, c doctype, c paymentterm and m pricelist. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/c_invoice.md).
4. **Payment** (`c_payment`): created from the c invoice it refers to (`c_invoice_id`). Each one names its ad org, c currency and c doctype. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/c_payment.md).
5. **Allocation** (`c_allocationhdr`): follows the c payment; no declared reference joins them (the application links them). Each one names its c currency. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/c_allocationhdr.md).
6. **Accounting Fact** (`fact_acct`): follows the c allocationhdr; no declared reference joins them (the application links them). Each one names its ad client, ad org, ad table, c acctschema, c currency and c elementvalue.

## Measured by

The mart(s) [gold__category_region_sales](../../target/gold/marts/category_region_sales.md), [gold__invoices_by_month](../../target/gold/marts/invoices_by_month.md), [gold__orders_per_customer](../../target/gold/marts/orders_per_customer.md), [gold__sales_by_month](../../target/gold/marts/sales_by_month.md) read tables of this flow.
