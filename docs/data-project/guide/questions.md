---
title: "Questions the data answers"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.c3649a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Questions the data answers

The business questions the 4 gold mart(s) answer, each with the mart that answers it and the source tables it reads. Ask a new question by describing a mart; the pipeline drafts it.

## monthly sales by product category and region for completed orders, last two years

Answered by the mart [gold__category_region_sales](../target/gold/marts/category_region_sales.md), one row per month and product_category and region. It reads [order](../guide/entities/c_order.md), [sales order line](../guide/entities/c_orderline.md), [region](../guide/entities/c_region.md), [product category](../guide/entities/m_product_category.md).

## Completed customer invoices per month

Answered by the mart [gold__invoices_by_month](../target/gold/marts/invoices_by_month.md), one row per month. It reads [invoice](../guide/entities/c_invoice.md).

## number of completed sales orders per customer and month

Answered by the mart [gold__orders_per_customer](../target/gold/marts/orders_per_customer.md), one row per month and customer. It reads [business partner](../guide/entities/c_bpartner.md), [order](../guide/entities/c_order.md).

## Completed sales orders per month and customer

Answered by the mart [gold__sales_by_month](../target/gold/marts/sales_by_month.md), one row per month and customer. It reads [business partner](../guide/entities/c_bpartner.md), [order](../guide/entities/c_order.md).

