---
title: "Discount Schema (m_discountschema)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.27a58b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Discount Schema (m_discountschema)

Discount Schema (`m_discountschema`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_discountschema.md#what-it-is" facts="935a97efeeef71bf" status="template" -->
One row is one discount schema, identified by `m_discountschema_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 5 of 19 columns; every column is on the [reference page](../../source/data-model/m/m_discountschema.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Discount Schema | `m_discountschema_id` | Schema to calculate the trade discount percentage |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| dates | Valid from | `validfrom` | Valid from including this date (first day) |
| codes | Discount Type | `discounttype` | `B` Breaks, `F` Flat Percent, `P` Pricelist, `S` Formula |
| codes | Accumulation Level | `cumulativelevel` | `L` Line |

3 yes/no flags (`Y`/`N`, booleans in silver): Quantity based (`isquantitybased`), Process Now (`processing`), B.Partner Flat Discount (`isbpartnerflatdiscount`).

## Relationships

A discount schema has many lines (`M_DISCOUNTSCHEMALINE`). 4 table(s) point to it, among them business partner, business partner group, discount schema break, price list version.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_DISCOUNTSCHEMA` (incremental load), conformed in silver as [ADEMPIERE__M_DISCOUNTSCHEMA](../../target/silver/tables/adempiere__m_discountschema.md) ([how it is built](../../target/transformations/TR-631-adempiere__m_discountschema.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `m_discountschema`; 19 column(s), 0 declared reference(s); application model `org.compiere.model.X_M_DiscountSchema`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_discountschema.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_discountschema.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
