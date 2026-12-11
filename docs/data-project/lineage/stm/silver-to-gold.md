---
title: "Source-to-target mapping: silver → gold"
order: 54
ekos_generated: true
doc_id: PR-STM
purpose: "One row per target column - source, expression, type conversion, defaults, null handling, rules."
owner: "Data Engineer"
status: generated
version: 1.ee3c35
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Source-to-target mapping: silver → gold

Every gold column, parsed from the mart SQL. Rule ids: [requirements and constraints](../../business/requirements.md), [business rules](../../business/business-rules.md).

| Target column | Source column | Expression | Type (source → target) | Default | Null handling | DQ tests | Rules |
|---|---|---|---|---|---|---|---|
| [gold__category_region_sales.month](../../target/gold/marts/category_region_sales.md) | `ADEMPIERE__C_ORDER.DATEORDERED` | `DATE_TRUNC('MONTH', "c_order"."dateordered")` | `timestamp(6)` (same) | — | kept as is | — | BR-542, BR-543, BR-544, CON-001 |
| [gold__category_region_sales.product_category](../../target/gold/marts/category_region_sales.md) | `ADEMPIERE__M_PRODUCT_CATEGORY.NAME` | `"m_product_category"."name"` | `varchar` (same) | — | kept as is | — | BR-542, BR-543, BR-545, CON-001 |
| [gold__category_region_sales.region](../../target/gold/marts/category_region_sales.md) | `ADEMPIERE__C_REGION.NAME` | `"c_region"."name"` | `varchar` (same) | — | kept as is | — | BR-542, BR-543, BR-546, CON-001 |
| [gold__category_region_sales.sales](../../target/gold/marts/category_region_sales.md) | `ADEMPIERE__C_ORDERLINE.LINENETAMT` | `SUM("c_orderline"."linenetamt")` | `decimal(38,2)` (same) | — | kept as is | — | BR-542, BR-543, BR-547 |
| [gold__invoices_by_month.month](../../target/gold/marts/invoices_by_month.md) | `ADEMPIERE__C_INVOICE.DATEINVOICED` | `DATE_TRUNC('MONTH', "c_invoice"."dateinvoiced")` | `timestamp(6)` (same) | — | kept as is | — | BR-548, BR-549, BR-552, CON-002 |
| [gold__invoices_by_month.invoiced](../../target/gold/marts/invoices_by_month.md) | `ADEMPIERE__C_INVOICE.GRANDTOTAL` | `SUM("c_invoice"."grandtotal")` | `decimal(38,2)` (same) | — | kept as is | — | BR-548, BR-549, BR-550 |
| [gold__invoices_by_month.invoices](../../target/gold/marts/invoices_by_month.md) | — | — | — | — | kept as is | — | BR-548, BR-549, BR-551 ⚠ incomplete |
| [gold__orders_per_customer.month](../../target/gold/marts/orders_per_customer.md) | `ADEMPIERE__C_ORDER.CREATED` | `DATE_TRUNC('MONTH', "c_order"."created")` | `timestamp(6)` (same) | — | kept as is | — | BR-555, BR-556, BR-557, CON-003 |
| [gold__orders_per_customer.customer](../../target/gold/marts/orders_per_customer.md) | `ADEMPIERE__C_BPARTNER.NAME` | `"c_bpartner"."name"` | `varchar` (same) | — | kept as is | — | BR-554, BR-555, BR-556, CON-003 |
| [gold__orders_per_customer.count_of_c_order_id](../../target/gold/marts/orders_per_customer.md) | — | — | — | — | kept as is | — | BR-553, BR-555, BR-556 ⚠ incomplete |
| [gold__sales_by_month.month](../../target/gold/marts/sales_by_month.md) | `ADEMPIERE__C_ORDER.DATEORDERED` | `DATE_TRUNC('MONTH', "c_order"."dateordered")` | `timestamp(6)` (same) | — | kept as is | — | BR-559, BR-560, BR-561, CON-004 |
| [gold__sales_by_month.customer](../../target/gold/marts/sales_by_month.md) | `ADEMPIERE__C_BPARTNER.NAME` | `"c_bpartner"."name"` | `varchar` (same) | — | kept as is | — | BR-558, BR-559, BR-560, CON-004 |
| [gold__sales_by_month.total](../../target/gold/marts/sales_by_month.md) | `ADEMPIERE__C_ORDER.GRANDTOTAL` | `SUM("c_order"."grandtotal")` | `decimal(38,2)` (same) | — | kept as is | — | BR-559, BR-560, BR-563 |
| [gold__sales_by_month.orders](../../target/gold/marts/sales_by_month.md) | — | — | — | — | kept as is | — | BR-559, BR-560, BR-562 ⚠ incomplete |
