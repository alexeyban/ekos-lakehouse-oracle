---
title: "Commission (c_commission)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.d21399
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Commission (c_commission)

Commission (`c_commission`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_commission.md#what-it-is" facts="9c58bc26235caaf6" status="template" -->
One row is one commission, identified by `c_commission_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 9 of 21 columns; every column is on the [reference page](../../source/data-model/c/c_commission.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Commission | `c_commission_id` | Commission |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| refers to | Business Partner | `c_bpartner_id` | → C bpartner |
| refers to | Currency | `c_currency_id` | → C currency |
| refers to | Charge | `c_charge_id` | → C charge |
| refers to | Product | `m_product_id` | → M product |
| dates | Date Last Run | `datelastrun` | Date the process was last run. |
| status | Frequency Type | `frequencytype` | `M` Monthly, `Q` Quarterly, `W` Weekly, `Y` Yearly |
| status | Calculation Basis | `docbasistype` | `I` Invoice, `O` Order, `R` Receipt |

2 yes/no flags (`Y`/`N`, booleans in silver): List Details (`listdetails`), Process Now (`processing`).

## Relationships

Each commission belongs to one [c bpartner](../../guide/entities/c_bpartner.md) (`c_bpartner_id`). Each commission belongs to one c currency (`c_currency_id`). A commission may refer to a c charge (`c_charge_id`). A commission may refer to a m product (`m_product_id`). A commission has many lines (`C_COMMISSIONLINE`). 1 table(s) point to it, among them c commissionrun.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_COMMISSION` (incremental load), conformed in silver as [ADEMPIERE__C_COMMISSION](../../target/silver/tables/adempiere__c_commission.md) ([how it is built](../../target/transformations/TR-399-adempiere__c_commission.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `c_commission`; 21 column(s), 4 declared reference(s); application model `org.compiere.model.X_C_Commission`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_commission.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_commission.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
