---
title: "Project (c_project)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.edad44
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Project (c_project)

Project (`c_project`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_project.md#what-it-is" facts="ee80da6ad5d6b6eb" status="template" -->
One row is one project, identified by `c_project_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 14 of 48 columns; every column is on the [reference page](../../source/data-model/c/c_project.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Project | `c_project_id` | Financial Project |
| identity | Search Key | `value` | Search key for the record in the format required - must be unique |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| refers to | User/Contact | `ad_user_id` | → User/Contact |
| refers to | Business Partner | `c_bpartner_id` | → Business Partner |
| refers to | Partner Location | `c_bpartner_location_id` | → Partner Location |
| refers to | Payment Term | `c_paymentterm_id` | → Payment Term |
| money | Price List Version | `m_pricelist_version_id` | → Price List Version |
| money | Planned Amount | `plannedamt` | Planned amount for this project |
| money | Planned Margin | `plannedmarginamt` | Project&#039;s planned margin amount |
| money | Committed Amount | `committedamt` | The (legal) commitment amount |
| dates | Contract Date | `datecontract` | The (planned) effective date of this document. |
| dates | Finish Date | `datefinish` | Finish or (planned) completion date |
| codes | Project Category | `projectcategory` | `A` Asset Project, `N` General, `S` Service (Charge) Project, `W` Work Order (Job) |

5 yes/no flags (`Y`/`N`, booleans in silver): Summary Level (`issummary`), Commitment (`iscommitment`), Processed (`processed`), Commitment is Ceiling (`iscommitceiling`), Process Now (`processing`).

## Relationships

Each project refers to a [business partner](../../guide/entities/c_bpartner.md) in 2 roles (`c_bpartner_id`, `c_bpartnersr_id`). Each project belongs to one currency (`c_currency_id`). A project may refer to an activity (`c_activity_id`). A project may refer to a partner location (`c_bpartner_location_id`). A project may refer to a campaign (`c_campaign_id`). It refers to 8 more tables. A project has many lines (`C_PROJECTLINE`). 48 table(s) point to it, among them asset addition, cash journal, invoice, order, sales order line, payment and 42 more.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_PROJECT` (full load), conformed in silver as [ADEMPIERE__C_PROJECT](../../target/silver/tables/adempiere__c_project.md) ([how it is built](../../target/transformations/TR-480-adempiere__c_project.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `c_project`; 48 column(s), 13 declared reference(s); application model `org.compiere.model.X_C_Project`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_project.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_project.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
