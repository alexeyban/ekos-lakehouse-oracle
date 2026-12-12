---
title: "Source-to-target mapping: gold back to source"
order: 55
ekos_generated: true
doc_id: PR-STM
purpose: "One row per target column - source, expression, type conversion, defaults, null handling, rules."
owner: "Data Engineer"
status: generated
version: 2.80e5f4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Source-to-target mapping: gold back to source

Every gold column back to the source columns it derives from, with the transform at each layer. Rule ids: [requirements and constraints](../../business/requirements.md), [business rules](../../business/business-rules.md).

| Gold column | Source column | Transform chain (bronze → silver → gold) | Type (source → gold) | Rules |
|---|---|---|---|---|
| [category_region_sales.month](../../target/gold/marts/category_region_sales.md) | [ADEMPIERE.C_ORDER.DATEORDERED](../../source/data-model/c/c_order.md) | `CAST("DATEORDERED" AS timestamp(6)) [widening]` → `bronze."dateordered"` → `DATE_TRUNC('MONTH', "c_order"."dateordered")` | `DATE` → `timestamp(6)` | BR-001, BR-002, BR-003, CON-542 |
| [category_region_sales.product_category](../../target/gold/marts/category_region_sales.md) | [ADEMPIERE.M_PRODUCT_CATEGORY.NAME](../../source/data-model/m/m_product_category.md) | pass-through → `latest."name"` → `"m_product_category"."name"` | `VARCHAR2(60 CHAR)` → `varchar` | BR-001, BR-002, BR-004, CON-542 |
| [category_region_sales.region](../../target/gold/marts/category_region_sales.md) | [ADEMPIERE.C_REGION.NAME](../../source/data-model/c/c_region.md) | pass-through → `latest."name"` → `"c_region"."name"` | `VARCHAR2(60 CHAR)` → `varchar` | BR-001, BR-002, BR-005, CON-542 |
| [category_region_sales.sales](../../target/gold/marts/category_region_sales.md) | [ADEMPIERE.C_ORDERLINE.LINENETAMT](../../source/data-model/c/c_orderline.md) | `CAST("LINENETAMT" AS decimal(38,2)) [narrowing_safe]` → `bronze."linenetamt"` → `SUM("c_orderline"."linenetamt")` | `NUMBER` → `decimal(38,2)` | BR-001, BR-002, BR-006 |
| [invoices_by_month.month](../../target/gold/marts/invoices_by_month.md) | [ADEMPIERE.C_INVOICE.DATEINVOICED](../../source/data-model/c/c_invoice.md) | `CAST("DATEINVOICED" AS timestamp(6)) [widening]` → `bronze."dateinvoiced"` → `DATE_TRUNC('MONTH', "c_invoice"."dateinvoiced")` | `DATE` → `timestamp(6)` | BR-007, BR-008, BR-011, CON-543 |
| [invoices_by_month.invoiced](../../target/gold/marts/invoices_by_month.md) | [ADEMPIERE.C_INVOICE.GRANDTOTAL](../../source/data-model/c/c_invoice.md) | `CAST("GRANDTOTAL" AS decimal(38,2)) [narrowing_safe]` → `bronze."grandtotal"` → `SUM("c_invoice"."grandtotal")` | `NUMBER` → `decimal(38,2)` | BR-007, BR-008, BR-009 |
| [invoices_by_month.invoices](../../target/gold/marts/invoices_by_month.md) | ⚠ no source | — | — | BR-007, BR-008, BR-010 |
| [orders_per_customer.month](../../target/gold/marts/orders_per_customer.md) | [ADEMPIERE.C_ORDER.CREATED](../../source/data-model/c/c_order.md) | `CAST("CREATED" AS timestamp(6)) [widening]` → `bronze."created"` → `DATE_TRUNC('MONTH', "c_order"."created")` | `DATE` → `timestamp(6)` | BR-014, BR-015, BR-016, CON-544 |
| [orders_per_customer.customer](../../target/gold/marts/orders_per_customer.md) | [ADEMPIERE.C_BPARTNER.NAME](../../source/data-model/c/c_bpartner.md) | pass-through → `latest."name"` → `"c_bpartner"."name"` | `VARCHAR2(120 CHAR)` → `varchar` | BR-013, BR-014, BR-015, CON-544 |
| [orders_per_customer.count_of_c_order_id](../../target/gold/marts/orders_per_customer.md) | ⚠ no source | — | — | BR-012, BR-014, BR-015 |
| [sales_by_month.month](../../target/gold/marts/sales_by_month.md) | [ADEMPIERE.C_ORDER.DATEORDERED](../../source/data-model/c/c_order.md) | `CAST("DATEORDERED" AS timestamp(6)) [widening]` → `bronze."dateordered"` → `DATE_TRUNC('MONTH', "c_order"."dateordered")` | `DATE` → `timestamp(6)` | BR-018, BR-019, BR-020, CON-545 |
| [sales_by_month.customer](../../target/gold/marts/sales_by_month.md) | [ADEMPIERE.C_BPARTNER.NAME](../../source/data-model/c/c_bpartner.md) | pass-through → `latest."name"` → `"c_bpartner"."name"` | `VARCHAR2(120 CHAR)` → `varchar` | BR-017, BR-018, BR-019, CON-545 |
| [sales_by_month.total](../../target/gold/marts/sales_by_month.md) | [ADEMPIERE.C_ORDER.GRANDTOTAL](../../source/data-model/c/c_order.md) | `CAST("GRANDTOTAL" AS decimal(38,2)) [narrowing_safe]` → `bronze."grandtotal"` → `SUM("c_order"."grandtotal")` | `NUMBER` → `decimal(38,2)` | BR-018, BR-019, BR-022 |
| [sales_by_month.orders](../../target/gold/marts/sales_by_month.md) | ⚠ no source | — | — | BR-018, BR-019, BR-021 |
