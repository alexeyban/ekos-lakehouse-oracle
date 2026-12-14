---
title: "BOM &amp; Formula (pp_product_bom)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.1454ec
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# BOM &amp; Formula (pp_product_bom)

BOM &amp; Formula (`pp_product_bom`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/pp_product_bom.md#what-it-is" facts="d2028a89ac7a5c4b" status="template" -->
One row is one BOM &amp; formula, identified by `pp_product_bom_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 12 of 25 columns; every column is on the [reference page](../../source/data-model/pp/pp_product_bom.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Search Key | `value` | Search key for the record in the format required - must be unique |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| identity |  | `documentno` |  |
| identity | BOM &amp; Formula | `pp_product_bom_id` | BOM &amp; Formula |
| refers to | Change Notice | `m_changenotice_id` | → Change Notice |
| refers to | Product | `m_product_id` | → Product |
| refers to | Attribute Set Instance | `m_attributesetinstance_id` | → Attribute Set Instance |
| refers to | UOM | `c_uom_id` | → UOM |
| dates | Valid from | `validfrom` | Valid from including this date (first day) |
| dates | Valid to | `validto` | Valid to including this date (last day) |
| codes | BOM Type | `bomtype` | `A` Current Active, `C` Product Configure, `F` Future, `K` Make-To-Kit, and 5 more |
| codes | BOM Use | `bomuse` | `A` Master, `E` Engineering, `M` Manufacturing, `P` Planning, and 1 more |

1 yes/no flags (`Y`/`N`, booleans in silver): Process Now (`processing`).

## Relationships

Each BOM &amp; formula belongs to one product (`m_product_id`). A BOM &amp; formula may refer to a UOM (`c_uom_id`). A BOM &amp; formula may refer to an attribute set instance (`m_attributesetinstance_id`). A BOM &amp; formula may refer to a change notice (`m_changenotice_id`). A BOM &amp; formula has many lines (`PP_PRODUCT_BOMLINE`). 8 table(s) point to it, among them production, change request, manufacturing order, product planning, quality specification, group and 2 more.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.PP_PRODUCT_BOM` (incremental load), conformed in silver as [ADEMPIERE__PP_PRODUCT_BOM](../../target/silver/tables/adempiere__pp_product_bom.md) ([how it is built](../../target/transformations/TR-775-adempiere__pp_product_bom.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `pp_product_bom`; 25 column(s), 4 declared reference(s); application model `org.eevolution.model.X_PP_Product_BOM`. Every column, key, code and check: the [reference page](../../source/data-model/pp/pp_product_bom.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.pp_product_bom.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
