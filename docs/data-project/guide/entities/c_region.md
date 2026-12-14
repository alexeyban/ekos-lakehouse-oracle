---
title: "Region (c_region)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.054be2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Region (c_region)

Region (`c_region`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_region.md#what-it-is" facts="723c929325f094ca" status="template" -->
One row is one region, identified by `c_region_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 3 of 13 columns; every column is on the [reference page](../../source/data-model/c/c_region.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Region | `c_region_id` | Identifies a geographical Region |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| refers to | Country | `c_country_id` | → Country |

1 yes/no flags (`Y`/`N`, booleans in silver): Default (`isdefault`).

## Relationships

Each region belongs to one country (`c_country_id`). Each region belongs to one tenant (`ad_client_id`). Each region belongs to one organization (`ad_org_id`). 8 table(s) point to it, among them city, address, tax, freight, region trl, import business partner and 2 more.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_REGION` (incremental load), conformed in silver as [ADEMPIERE__C_REGION](../../target/silver/tables/adempiere__c_region.md) ([how it is built](../../target/transformations/TR-491-adempiere__c_region.md)). Read by the mart(s) [gold__category_region_sales](../../target/gold/marts/category_region_sales.md).

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `c_region`; 13 column(s), 3 declared reference(s); application model `org.compiere.model.X_C_Region`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_region.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_region.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
