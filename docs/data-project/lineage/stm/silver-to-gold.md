---
title: "Source-to-target mapping: silver → gold"
order: 54
ekos_generated: true
doc_id: PR-STM
purpose: "One row per target column - source, expression, type conversion, defaults, null handling, rules."
owner: "Data Engineer"
status: generated
version: 2.1f7254
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Source-to-target mapping: silver → gold

Every gold column, parsed from the mart SQL. Rule ids: [requirements and constraints](../../business/requirements.md), [business rules](../../business/business-rules.md).

Null handling: kept as is (all 14 rows).

| Target column | Source column | Expression | Type (source → target) | Rules |
|---|---|---|---|---|
| [gold__category_region_sales.month](../../target/gold/marts/category_region_sales.md) | `ADEMPIERE__C_ORDER.DATEORDERED` | `DATE_TRUNC('MONTH', "c_order"."dateordered")` | `timestamp(6)` (same) | BR-001, BR-002, BR-003, CON-542 |
| [gold__category_region_sales.product_category](../../target/gold/marts/category_region_sales.md) | `ADEMPIERE__M_PRODUCT_CATEGORY.NAME` | `"m_product_category"."name"` | `varchar` (same) | BR-001, BR-002, BR-004, CON-542 |
| [gold__category_region_sales.region](../../target/gold/marts/category_region_sales.md) | `ADEMPIERE__C_REGION.NAME` | `"c_region"."name"` | `varchar` (same) | BR-001, BR-002, BR-005, CON-542 |
| [gold__category_region_sales.sales](../../target/gold/marts/category_region_sales.md) | `ADEMPIERE__C_ORDERLINE.LINENETAMT` | `SUM("c_orderline"."linenetamt")` | `decimal(38,2)` (same) | BR-001, BR-002, BR-006 |
| [gold__invoices_by_month.month](../../target/gold/marts/invoices_by_month.md) | `ADEMPIERE__C_INVOICE.DATEINVOICED` | `DATE_TRUNC('MONTH', "c_invoice"."dateinvoiced")` | `timestamp(6)` (same) | BR-007, BR-008, BR-011, CON-543 |
| [gold__invoices_by_month.invoiced](../../target/gold/marts/invoices_by_month.md) | `ADEMPIERE__C_INVOICE.GRANDTOTAL` | `SUM("c_invoice"."grandtotal")` | `decimal(38,2)` (same) | BR-007, BR-008, BR-009 |
| [gold__invoices_by_month.invoices](../../target/gold/marts/invoices_by_month.md) | — | — | — | BR-007, BR-008, BR-010 ⚠ incomplete |
| [gold__orders_per_customer.month](../../target/gold/marts/orders_per_customer.md) | `ADEMPIERE__C_ORDER.CREATED` | `DATE_TRUNC('MONTH', "c_order"."created")` | `timestamp(6)` (same) | BR-014, BR-015, BR-016, CON-544 |
| [gold__orders_per_customer.customer](../../target/gold/marts/orders_per_customer.md) | `ADEMPIERE__C_BPARTNER.NAME` | `"c_bpartner"."name"` | `varchar` (same) | BR-013, BR-014, BR-015, CON-544 |
| [gold__orders_per_customer.count_of_c_order_id](../../target/gold/marts/orders_per_customer.md) | — | — | — | BR-012, BR-014, BR-015 ⚠ incomplete |
| [gold__sales_by_month.month](../../target/gold/marts/sales_by_month.md) | `ADEMPIERE__C_ORDER.DATEORDERED` | `DATE_TRUNC('MONTH', "c_order"."dateordered")` | `timestamp(6)` (same) | BR-018, BR-019, BR-020, CON-545 |
| [gold__sales_by_month.customer](../../target/gold/marts/sales_by_month.md) | `ADEMPIERE__C_BPARTNER.NAME` | `"c_bpartner"."name"` | `varchar` (same) | BR-017, BR-018, BR-019, CON-545 |
| [gold__sales_by_month.total](../../target/gold/marts/sales_by_month.md) | `ADEMPIERE__C_ORDER.GRANDTOTAL` | `SUM("c_order"."grandtotal")` | `decimal(38,2)` (same) | BR-018, BR-019, BR-022 |
| [gold__sales_by_month.orders](../../target/gold/marts/sales_by_month.md) | — | — | — | BR-018, BR-019, BR-021 ⚠ incomplete |
