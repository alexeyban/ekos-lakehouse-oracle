---
title: "Payment Selection (c_payselection)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.3a0cf1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Payment Selection (c_payselection)

Payment Selection (`c_payselection`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_payselection.md#what-it-is" facts="e8dde2e3eacbc37a" status="template" -->
One row is one payment selection, identified by `c_payselection_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 5 of 20 columns; every column is on the [reference page](../../source/data-model/c/c_payselection.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Payment Selection | `c_payselection_id` | Payment Selection |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| refers to | Bank Account | `c_bankaccount_id` | → Bank Account |
| money | Total Amount | `totalamt` | Total Amount |
| dates | Payment date | `paydate` | Date Payment made |

4 yes/no flags (`Y`/`N`, booleans in silver): Approved (`isapproved`), Process Now (`processing`), Processed (`processed`), One Payment Per Invoice (`isonepaymentperinvoice`).

## Relationships

Each payment selection belongs to one bank account (`c_bankaccount_id`). A payment selection has many lines (`C_PAYSELECTIONLINE`). 2 table(s) point to it, among them pay selection check, payroll process.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_PAYSELECTION` (full load), conformed in silver as [ADEMPIERE__C_PAYSELECTION](../../target/silver/tables/adempiere__c_payselection.md) ([how it is built](../../target/transformations/TR-469-adempiere__c_payselection.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

The application requires `processing` but the database allows NULL there: rows written outside the application may lack them.

1 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `c_payselection`; 20 column(s), 1 declared reference(s); application model `org.compiere.model.X_C_PaySelection`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_payselection.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_payselection.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
