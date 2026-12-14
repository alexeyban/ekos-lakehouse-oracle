---
title: "Network Distribution (dd_networkdistribution)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.171d5e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Network Distribution (dd_networkdistribution)

Network Distribution (`dd_networkdistribution`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/dd_networkdistribution.md#what-it-is" facts="99cf3156a6ce08ee" status="template" -->
One row is one network distribution, identified by `dd_networkdistribution_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 7 of 20 columns; every column is on the [reference page](../../source/data-model/dd/dd_networkdistribution.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Network Distribution | `dd_networkdistribution_id` | Network Distribution |
| identity | Search Key | `value` | Search key for the record in the format required - must be unique |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Change Notice | `m_changenotice_id` | → Change Notice |
| dates | Valid from | `validfrom` | Valid from including this date (first day) |
| dates | Valid to | `validto` | Valid to including this date (last day) |

1 yes/no flags (`Y`/`N`, booleans in silver): Process Now (`processing`).

## Relationships

A network distribution may refer to a change notice (`m_changenotice_id`). A network distribution has many lines (`DD_NETWORKDISTRIBUTIONLINE`). 2 table(s) point to it, among them product planning, import product planning.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.DD_NETWORKDISTRIBUTION` (incremental load), conformed in silver as [ADEMPIERE__DD_NETWORKDISTRIBUTION](../../target/silver/tables/adempiere__dd_networkdistribution.md) ([how it is built](../../target/transformations/TR-542-adempiere__dd_networkdistribution.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `dd_networkdistribution`; 20 column(s), 1 declared reference(s); application model `org.eevolution.model.X_DD_NetworkDistribution`. Every column, key, code and check: the [reference page](../../source/data-model/dd/dd_networkdistribution.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.dd_networkdistribution.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
