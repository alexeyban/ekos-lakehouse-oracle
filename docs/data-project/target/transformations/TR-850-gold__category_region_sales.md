---
title: "TR-850 gold__category_region_sales"
order: 1249
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9ec247
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-850 gold__category_region_sales

How `gold.category_region_sales` is built from 7 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-850 |
| Input | [ADEMPIERE__C_BPARTNER_LOCATION](../../target/silver/tables/adempiere__c_bpartner_location.md)<br>[ADEMPIERE__C_LOCATION](../../target/silver/tables/adempiere__c_location.md)<br>[ADEMPIERE__C_ORDER](../../target/silver/tables/adempiere__c_order.md)<br>[ADEMPIERE__C_ORDERLINE](../../target/silver/tables/adempiere__c_orderline.md)<br>[ADEMPIERE__C_REGION](../../target/silver/tables/adempiere__c_region.md)<br>[ADEMPIERE__M_PRODUCT](../../target/silver/tables/adempiere__m_product.md)<br>[ADEMPIERE__M_PRODUCT_CATEGORY](../../target/silver/tables/adempiere__m_product_category.md) |
| Output | `gold.category_region_sales` — [model page](../../target/gold/marts/category_region_sales.md) |
| Type | aggregation, join/conform, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. Read `ADEMPIERE__C_ORDERLINE` as `C_ORDERLINE`.
2. Join `ADEMPIERE__C_ORDER` as `C_ORDER` (left) on `"C_ORDERLINE"."C_ORDER_ID" = "C_ORDER"."C_ORDER_ID"`.
3. Join `ADEMPIERE__C_BPARTNER_LOCATION` as `C_BPARTNER_LOCATION` (left) on `"C_ORDERLINE"."C_BPARTNER_LOCATION_ID" = "C_BPARTNER_LOCATION"."C_BPARTNER_LOCATION_ID"`.
4. Join `ADEMPIERE__C_LOCATION` as `C_LOCATION` (left) on `"C_BPARTNER_LOCATION"."C_LOCATION_ID" = "C_LOCATION"."C_LOCATION_ID"`.
5. Join `ADEMPIERE__C_REGION` as `C_REGION` (left) on `"C_LOCATION"."C_REGION_ID" = "C_REGION"."C_REGION_ID"`.
6. Join `ADEMPIERE__M_PRODUCT` as `M_PRODUCT` (left) on `"C_ORDERLINE"."M_PRODUCT_ID" = "M_PRODUCT"."M_PRODUCT_ID"`.
7. Join `ADEMPIERE__M_PRODUCT_CATEGORY` as `M_PRODUCT_CATEGORY` (left) on `"M_PRODUCT"."M_PRODUCT_CATEGORY_ID" = "M_PRODUCT_CATEGORY"."M_PRODUCT_CATEGORY_ID"`.
8. Keep rows where `"C_ORDER"."DOCSTATUS" = 'CO'`.
9. Keep rows where `"C_ORDER"."ISSOTRX" = TRUE`.
10. `month` = `C_ORDER.DATEORDERED` truncated to the month.
11. Rename `M_PRODUCT_CATEGORY.NAME` to `product_category`.
12. Rename `C_REGION.NAME` to `region`.
13. `sales` = the sum of `C_ORDERLINE.LINENETAMT`.
14. One row per `DATE_TRUNC('MONTH', "C_ORDER"."DATEORDERED")`, `"M_PRODUCT_CATEGORY"."NAME"`, `"C_REGION"."NAME"`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-001 | `category_region_sales` counts only rows where `C_ORDER.docstatus = 'CO'`. | — |
| BR-002 | `category_region_sales` counts only rows where `c_order.issotrx is true`. | — |
| BR-003 | `category_region_sales.month` is month of c_order.dateordered via c_orderline.c_order_id. | — |
| BR-004 | `category_region_sales.product_category` is m_product_category.name via c_orderline.m_product_id, m_product.m_product_category_id. | — |
| BR-005 | `category_region_sales.region` is c_region.name via c_orderline.c_bpartner_location_id, c_location.c_region_id. | — |
| BR-006 | `category_region_sales.sales` is sum of c_orderline.linenetamt. | — |
| CON-542 | `gold.category_region_sales` has one row per `month`, `product_category`, `region`. | unique combination (month, product_category, region): not run |

## Error handling

- Rows dropped, not kept anywhere: rows failing `"C_ORDER"."DOCSTATUS" = 'CO'`; rows failing `"C_ORDER"."ISSOTRX" = TRUE`.
- 1 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `gold.category_region_sales` — [model page](../../target/gold/marts/category_region_sales.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-gold__category_region_sales-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
