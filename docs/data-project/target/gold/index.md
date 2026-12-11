---
title: "Gold"
order: 44
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.500c6e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Gold

Marts built from written business descriptions (RFC 0195): every term resolves to a silver column or is asked back, nothing is invented, and each mart is approved by merge.

| Mart | Question | Grain | Reads | Health |
|---|---|---|---|---|
| [category_region_sales](../../target/gold/marts/category_region_sales.md) | monthly sales by product category and region for completed orders, last two years | month, product_category, region | ADEMPIERE__C_BPARTNER_LOCATION, ADEMPIERE__C_LOCATION, ADEMPIERE__C_ORDER, ADEMPIERE__C_ORDERLINE, ADEMPIERE__C_REGION, ADEMPIERE__M_PRODUCT, ADEMPIERE__M_PRODUCT_CATEGORY | — |
| [invoices_by_month](../../target/gold/marts/invoices_by_month.md) | Completed customer invoices per month. | month | ADEMPIERE__C_INVOICE | — |
| [orders_per_customer](../../target/gold/marts/orders_per_customer.md) | number of completed sales orders per customer and month | month, customer | ADEMPIERE__C_BPARTNER, ADEMPIERE__C_ORDER | — |
| [sales_by_month](../../target/gold/marts/sales_by_month.md) | Completed sales orders per month and customer. | month, customer | ADEMPIERE__C_BPARTNER, ADEMPIERE__C_ORDER | — |

## Marts and the silver models they read

```mermaid
flowchart LR
  gold__category_region_sales[["gold__category_region_sales"]]
  ADEMPIERE__C_BPARTNER_LOCATION["ADEMPIERE__C_BPARTNER_LOCATION"] --> gold__category_region_sales
  ADEMPIERE__C_LOCATION["ADEMPIERE__C_LOCATION"] --> gold__category_region_sales
  ADEMPIERE__C_ORDER["ADEMPIERE__C_ORDER"] --> gold__category_region_sales
  ADEMPIERE__C_ORDERLINE["ADEMPIERE__C_ORDERLINE"] --> gold__category_region_sales
  ADEMPIERE__C_REGION["ADEMPIERE__C_REGION"] --> gold__category_region_sales
  ADEMPIERE__M_PRODUCT["ADEMPIERE__M_PRODUCT"] --> gold__category_region_sales
  ADEMPIERE__M_PRODUCT_CATEGORY["ADEMPIERE__M_PRODUCT_CATEGORY"] --> gold__category_region_sales
  gold__invoices_by_month[["gold__invoices_by_month"]]
  ADEMPIERE__C_INVOICE["ADEMPIERE__C_INVOICE"] --> gold__invoices_by_month
  gold__orders_per_customer[["gold__orders_per_customer"]]
  ADEMPIERE__C_BPARTNER["ADEMPIERE__C_BPARTNER"] --> gold__orders_per_customer
  ADEMPIERE__C_ORDER["ADEMPIERE__C_ORDER"] --> gold__orders_per_customer
  gold__sales_by_month[["gold__sales_by_month"]]
  ADEMPIERE__C_BPARTNER["ADEMPIERE__C_BPARTNER"] --> gold__sales_by_month
  ADEMPIERE__C_ORDER["ADEMPIERE__C_ORDER"] --> gold__sales_by_month
```
