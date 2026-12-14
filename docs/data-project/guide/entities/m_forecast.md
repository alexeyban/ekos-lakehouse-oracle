---
title: "Forecast (m_forecast)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.437cda
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Forecast (m_forecast)

Forecast (`m_forecast`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_forecast.md#what-it-is" facts="5c73ae8b5c75707b" status="template" -->
One row is one forecast, identified by `m_forecast_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 5 of 17 columns; every column is on the [reference page](../../source/data-model/m/m_forecast.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Forecast | `m_forecast_id` | Material Forecast |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| refers to | Calendar | `c_calendar_id` | → Calendar |
| refers to | Year | `c_year_id` | → Year |
| refers to | Price List | `m_pricelist_id` | → Price List |

2 yes/no flags (`Y`/`N`, booleans in silver): Default (`isdefault`), Process Now (`processing`).

## Relationships

Each forecast belongs to one calendar (`c_calendar_id`). Each forecast belongs to one year (`c_year_id`). A forecast may refer to a price list (`m_pricelist_id`). A forecast has many lines (`M_FORECASTLINE`). 2 table(s) point to it, among them material requirement planning, import product planning.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_FORECAST` (incremental load), conformed in silver as [ADEMPIERE__M_FORECAST](../../target/silver/tables/adempiere__m_forecast.md) ([how it is built](../../target/transformations/TR-640-adempiere__m_forecast.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `m_forecast`; 17 column(s), 3 declared reference(s); application model `org.compiere.model.X_M_Forecast`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_forecast.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_forecast.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
