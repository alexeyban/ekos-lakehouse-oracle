---
title: "M promotion (m_promotion)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.a658d6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M promotion (m_promotion)

M promotion (`m_promotion`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_promotion.md#what-it-is" facts="1f70ddb708d7022a" status="template" -->
One row is one m promotion, identified by `m_promotion_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 3 of 13 columns; every column is on the [reference page](../../source/data-model/m/m_promotion.md).

| group | column | meaning |
|---|---|---|
| identity | `m_promotion_id` |  |
| identity | `name` |  |
| refers to | `c_campaign_id` | → Campaign |

## Relationships

A m promotion may refer to a campaign (`c_campaign_id`). A m promotion has many lines (`M_PROMOTIONLINE`). 4 table(s) point to it, among them sales order line, m promotiondistribution, m promotionprecondition, m promotionreward.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_PROMOTION` (incremental load), conformed in silver as [ADEMPIERE__M_PROMOTION](../../target/silver/tables/adempiere__m_promotion.md) ([how it is built](../../target/transformations/TR-691-adempiere__m_promotion.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

1 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `m_promotion`; 13 column(s), 1 declared reference(s). Every column, key, code and check: the [reference page](../../source/data-model/m/m_promotion.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_promotion.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
