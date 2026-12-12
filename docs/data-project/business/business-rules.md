---
title: "Business rules"
order: 12
ekos_generated: true
doc_id: PR-BR
purpose: "Rules with business meaning, where each is implemented and where it is checked."
owner: "Business Analyst"
status: generated
version: 2.8b1fa3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Business rules

Rules with business meaning: the definitions of mart dimensions and measures, mart filters, glossary terms the marts use, assumptions taken from application code and tests that carry a description. Each states where it is implemented and where it is checked. Constraints the systems enforce are on [requirements and implemented constraints](../business/requirements.md).

| ID | Rule | Kind | Implemented in | Evidence |
|---|---|---|---|---|
| BR-001 | `category_region_sales` counts only rows where `C_ORDER.docstatus = 'CO'`. | mart filter | `where` of `gold__category_region_sales` | mart definition `marts/category_region_sales.md` |
| BR-002 | `category_region_sales` counts only rows where `c_order.issotrx is true`. | mart filter | `where` of `gold__category_region_sales` | mart definition `marts/category_region_sales.md` |
| BR-003 | `category_region_sales.month` is month of c_order.dateordered via c_orderline.c_order_id. | mart dimension | `gold__category_region_sales`.`month`: `DATE_TRUNC('MONTH', "c_order"."dateordered")` | mart definition `marts/category_region_sales.md` |
| BR-004 | `category_region_sales.product_category` is m_product_category.name via c_orderline.m_product_id, m_product.m_product_category_id. | mart dimension | `gold__category_region_sales`.`product_category`: `"m_product_category"."name"` | mart definition `marts/category_region_sales.md` |
| BR-005 | `category_region_sales.region` is c_region.name via c_orderline.c_bpartner_location_id, c_location.c_region_id. | mart dimension | `gold__category_region_sales`.`region`: `"c_region"."name"` | mart definition `marts/category_region_sales.md` |
| BR-006 | `category_region_sales.sales` is sum of c_orderline.linenetamt. | mart measure | `gold__category_region_sales`.`sales`: `SUM("c_orderline"."linenetamt")` | mart definition `marts/category_region_sales.md` |
| BR-007 | `invoices_by_month` counts only rows where `c_invoice.docstatus = 'CO'`. | mart filter | `where` of `gold__invoices_by_month` | mart definition `marts/invoices_by_month.md` |
| BR-008 | `invoices_by_month` counts only rows where `c_invoice.issotrx is true`. | mart filter | `where` of `gold__invoices_by_month` | mart definition `marts/invoices_by_month.md` |
| BR-009 | `invoices_by_month.invoiced` is sum of c_invoice.grandtotal. | mart measure | `gold__invoices_by_month`.`invoiced`: `SUM("c_invoice"."grandtotal")` | mart definition `marts/invoices_by_month.md` |
| BR-010 | `invoices_by_month.invoices` is count of c_invoice. | mart measure | `gold__invoices_by_month`.`invoices`: — | mart definition `marts/invoices_by_month.md` |
| BR-011 | `invoices_by_month.month` is month of c_invoice.dateinvoiced. | mart dimension | `gold__invoices_by_month`.`month`: `DATE_TRUNC('MONTH', "c_invoice"."dateinvoiced")` | mart definition `marts/invoices_by_month.md` |
| BR-012 | `orders_per_customer.count_of_c_order_id` is count of c_order. | mart measure | `gold__orders_per_customer`.`count_of_c_order_id`: — | mart definition `marts/orders_per_customer.md` |
| BR-013 | `orders_per_customer.customer` is c_bpartner.name via c_order.c_bpartner_id. | mart dimension | `gold__orders_per_customer`.`customer`: `"c_bpartner"."name"` | mart definition `marts/orders_per_customer.md` |
| BR-014 | `orders_per_customer` counts only rows where `C_ORDER.ISACTIVE = true`. | mart filter | `where` of `gold__orders_per_customer` | mart definition `marts/orders_per_customer.md` |
| BR-015 | `orders_per_customer` counts only rows where `c_order.docstatus = 'CO'`. | mart filter | `where` of `gold__orders_per_customer` | mart definition `marts/orders_per_customer.md` |
| BR-016 | `orders_per_customer.month` is month of C_ORDER.CREATED. | mart dimension | `gold__orders_per_customer`.`month`: `DATE_TRUNC('MONTH', "c_order"."created")` | mart definition `marts/orders_per_customer.md` |
| BR-017 | `sales_by_month.customer` is c_bpartner.name via c_order.c_bpartner_id. | mart dimension | `gold__sales_by_month`.`customer`: `"c_bpartner"."name"` | mart definition `marts/sales_by_month.md` |
| BR-018 | `sales_by_month` counts only rows where `c_order.docstatus = 'CO'`. | mart filter | `where` of `gold__sales_by_month` | mart definition `marts/sales_by_month.md` |
| BR-019 | `sales_by_month` counts only rows where `c_order.issotrx is true`. | mart filter | `where` of `gold__sales_by_month` | mart definition `marts/sales_by_month.md` |
| BR-020 | `sales_by_month.month` is month of c_order.dateordered. | mart dimension | `gold__sales_by_month`.`month`: `DATE_TRUNC('MONTH', "c_order"."dateordered")` | mart definition `marts/sales_by_month.md` |
| BR-021 | `sales_by_month.orders` is count of c_order. | mart measure | `gold__sales_by_month`.`orders`: — | mart definition `marts/sales_by_month.md` |
| BR-022 | `sales_by_month.total` is sum of c_order.grandtotal. | mart measure | `gold__sales_by_month`.`total`: `SUM("c_order"."grandtotal")` | mart definition `marts/sales_by_month.md` |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="business-rules-notes" -->
<!-- Rules only people know: exceptions, the reason behind a rule, who decides changes. -->
<!-- /ekos:manual -->
