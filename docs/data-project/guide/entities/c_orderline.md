---
title: "Sales Order Line (c_orderline)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.b22e03
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Sales Order Line (c_orderline)

Sales Order Line (`c_orderline`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_orderline.md#what-it-is" facts="8bec240ac0f43a2b" status="template" -->
One row is one sales Order Line, identified by `c_orderline_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 13 of 59 columns; every column is on the [reference page](../../source/data-model/c/c_orderline.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Sales Order Line | `c_orderline_id` | Sales Order Line |
| refers to | Order | `c_order_id` | → C order |
| refers to | Business Partner | `c_bpartner_id` | → C bpartner |
| refers to | Partner Location | `c_bpartner_location_id` | → C bpartner location |
| refers to | Product | `m_product_id` | → M product |
| money | List Price | `pricelist` | List Price |
| money | Unit Price | `priceactual` | Actual Price |
| money | Limit Price | `pricelimit` | Lowest price for a product |
| money | Line Amount | `linenetamt` | Line Extended Amount (Quantity * Actual Price) without Freight and Charges |
| dates | Date Ordered | `dateordered` | Date of Order |
| dates | Date Promised | `datepromised` | Date Order was promised |
| dates | Date Delivered | `datedelivered` | Date when the product was delivered |
| dates | Date Invoiced | `dateinvoiced` | Date printed on Invoice |

2 yes/no flags (`Y`/`N`, booleans in silver): Description Only (`isdescription`), Processed (`processed`).

## Relationships

Each sales Order Line belongs to one [c order](../../guide/entities/c_order.md) (`c_order_id`). A sales Order Line may refer to a [c bpartner](../../guide/entities/c_bpartner.md) (`c_bpartner_id`). A sales Order Line may refer to a [c project](../../guide/entities/c_project.md) (`c_project_id`). A sales Order Line may refer to a [m promotion](../../guide/entities/m_promotion.md) (`m_promotion_id`). Each sales Order Line belongs to one c currency (`c_currency_id`). It refers to 16 more tables. 13 table(s) point to it, among them m production, c commissiondetail, c invoiceline, c orderlandedcostallocation, m costdetail, m demanddetail and 7 more.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_ORDERLINE` (full load), conformed in silver as [ADEMPIERE__C_ORDERLINE](../../target/silver/tables/adempiere__c_orderline.md) ([how it is built](../../target/transformations/TR-456-adempiere__c_orderline.md)). Read by the mart(s) [gold__category_region_sales](../../target/gold/marts/category_region_sales.md).

## Watch out

No column is named like personal data.

The application requires `c_bpartner_location_id`, `m_attributesetinstance_id` but the database allows NULL there: rows written outside the application may lack them.

4 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `c_orderline`; 59 column(s), 22 declared reference(s); application model `org.compiere.model.X_C_OrderLine`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_orderline.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_orderline.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
