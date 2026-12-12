---
title: "Distribution List (m_distributionlist)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.eeb10b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Distribution List (m_distributionlist)

Distribution List (`m_distributionlist`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_distributionlist.md#what-it-is" facts="08eddeaa09a19761" status="template" -->
One row is one distribution List, identified by `m_distributionlist_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 3 of 14 columns; every column is on the [reference page](../../source/data-model/m/m_distributionlist.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Distribution List | `m_distributionlist_id` | Distribution Lists allow to distribute products to a selected list of partners |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| money | Total Ratio | `ratiototal` | Total of relative weight in a distribution |

1 yes/no flags (`Y`/`N`, booleans in silver): Process Now (`processing`).

## Relationships

A distribution List has many lines (`M_DISTRIBUTIONLISTLINE`). 2 table(s) point to it, among them m distributionrunline, t distributionrundetail.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_DISTRIBUTIONLIST` (full load), conformed in silver as [ADEMPIERE__M_DISTRIBUTIONLIST](../../target/silver/tables/adempiere__m_distributionlist.md) ([how it is built](../../target/transformations/TR-634-adempiere__m_distributionlist.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `m_distributionlist`; 14 column(s), 0 declared reference(s); application model `org.compiere.model.X_M_DistributionList`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_distributionlist.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_distributionlist.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
