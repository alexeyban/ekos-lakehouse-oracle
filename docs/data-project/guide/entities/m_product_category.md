---
title: "Product Category (m_product_category)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.11e05e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Product Category (m_product_category)

Product Category (`m_product_category`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_product_category.md#what-it-is" facts="2ebd0ea5a13da88a" status="template" -->
One row is one product Category, identified by `m_product_category_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 7 of 19 columns; every column is on the [reference page](../../source/data-model/m/m_product_category.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Product Category | `m_product_category_id` | Category of a Product |
| identity | Search Key | `value` | Search key for the record in the format required - must be unique |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| refers to | Asset Group | `a_asset_group_id` | → A asset group |
| refers to | Print Color | `ad_printcolor_id` | → Ad printcolor |
| refers to | Parent Product Category | `m_product_category_parent_id` | → M product category |
| status | Material Policy | `mmpolicy` | `F` FiFo, `L` LiFo |

2 yes/no flags (`Y`/`N`, booleans in silver): Default (`isdefault`), Self-Service (`isselfservice`).

## Relationships

A product Category may refer to a a asset group (`a_asset_group_id`). A product Category may refer to a ad printcolor (`ad_printcolor_id`). 15 table(s) point to it, among them c commissionline, c projectline, c rfq topicsubscriberonly, c taxdefinition, m discountschemabreak, m discountschemaline and 9 more.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_PRODUCT_CATEGORY` (incremental load), conformed in silver as [ADEMPIERE__M_PRODUCT_CATEGORY](../../target/silver/tables/adempiere__m_product_category.md) ([how it is built](../../target/transformations/TR-685-adempiere__m_product_category.md)). Read by the mart(s) [gold__category_region_sales](../../target/gold/marts/category_region_sales.md).

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `m_product_category`; 19 column(s), 3 declared reference(s); application model `org.compiere.model.X_M_Product_Category`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_product_category.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_product_category.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
