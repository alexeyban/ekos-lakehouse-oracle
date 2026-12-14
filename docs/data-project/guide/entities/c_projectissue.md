---
title: "Project Issue (c_projectissue)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.b54348
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Project Issue (c_projectissue)

Project Issue (`c_projectissue`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_projectissue.md#what-it-is" facts="299712ff50926fc8" status="template" -->
One row is one project issue, identified by `c_projectissue_id`.
<!-- /ekos:narrated -->

## Lifecycle

A project issue moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

Every status of Document Status (`docstatus`):

| status | meaning | role |
|---|---|---|
| `??` | Unknown |  |
| `AP` | Approved |  |
| `CL` | Closed | main path or exit |
| `CO` | Completed | main path or exit |
| `DR` | Drafted | main path or exit |
| `IN` | Invalid |  |
| `IP` | In Progress | main path or exit |
| `NA` | Not Approved |  |
| `RE` | Reversed | main path or exit |
| `VO` | Voided | main path or exit |
| `WC` | Waiting Confirmation |  |
| `WP` | Waiting Payment |  |

## Key fields

The fields a reader needs first, 8 of 27 columns; every column is on the [reference page](../../source/data-model/c/c_projectissue.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Project Issue | `c_projectissue_id` | Project Issues (Material, Labor) |
| refers to | Project | `c_project_id` | → Project |
| refers to | Product | `m_product_id` | → Product |
| refers to | Attribute Set Instance | `m_attributesetinstance_id` | → Attribute Set Instance |
| refers to | Locator | `m_locator_id` | → Locator |
| dates | Movement Date | `movementdate` | Date a product was moved in or out of inventory |
| codes | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |
| codes | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |

4 yes/no flags (`Y`/`N`, booleans in silver): Processed (`processed`), Posted (`posted`), Process Now (`processing`), Approved (`isapproved`).

## Relationships

Each project issue belongs to one [project](../../guide/entities/c_project.md) (`c_project_id`). Each project issue belongs to one locator (`m_locator_id`). Each project issue belongs to one product (`m_product_id`). A project issue may refer to an attribute set instance (`m_attributesetinstance_id`). A project issue may refer to a Shipment/Receipt line (`m_inoutline_id`). It refers to 1 more tables. 5 table(s) point to it, among them c projectissuema, project line, cost detail, inventory transaction, t transaction.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_PROJECTISSUE` (incremental load), conformed in silver as [ADEMPIERE__C_PROJECTISSUE](../../target/silver/tables/adempiere__c_projectissue.md) ([how it is built](../../target/transformations/TR-481-adempiere__c_projectissue.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

The application requires `m_attributesetinstance_id` but the database allows NULL there: rows written outside the application may lack them.

1 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `c_projectissue`; 27 column(s), 7 declared reference(s); application model `org.compiere.model.X_C_ProjectIssue`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_projectissue.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_projectissue.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
