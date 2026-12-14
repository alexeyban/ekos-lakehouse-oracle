---
title: "Requisition (m_requisition)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.5bdc4c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Requisition (m_requisition)

Requisition (`m_requisition`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_requisition.md#what-it-is" facts="ee1dfdaba8d2a0d6" status="template" -->
One row is one requisition, identified by `m_requisition_id`.
<!-- /ekos:narrated -->

## Lifecycle

A requisition moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 12 of 27 columns; every column is on the [reference page](../../source/data-model/m/m_requisition.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Requisition | `m_requisition_id` | Material Requisition |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | User/Contact | `ad_user_id` | → User/Contact |
| refers to | Price List | `m_pricelist_id` | → Price List |
| refers to | Warehouse | `m_warehouse_id` | → Warehouse |
| refers to | Document Type | `c_doctype_id` | → Document Type |
| money | Total Lines | `totallines` | Total of all document lines |
| dates | Date Required | `daterequired` | Date when required |
| dates | Document Date | `datedoc` | Date of the Document |
| codes | Priority | `priorityrule` | `1` Urgent, `3` High, `5` Medium, `7` Low, and 1 more |
| codes | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |
| codes | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |

4 yes/no flags (`Y`/`N`, booleans in silver): Approved (`isapproved`), Process Now (`processing`), Processed (`processed`), Posted (`posted`).

## Relationships

Each requisition belongs to one document type (`c_doctype_id`). Each requisition belongs to one price list (`m_pricelist_id`). Each requisition belongs to one warehouse (`m_warehouse_id`). Each requisition belongs to one User/Contact (`ad_user_id`). A requisition has many lines (`M_REQUISITIONLINE`). 1 table(s) point to it, among them material requirement planning.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_REQUISITION` (full load), conformed in silver as [ADEMPIERE__M_REQUISITION](../../target/silver/tables/adempiere__m_requisition.md) ([how it is built](../../target/transformations/TR-702-adempiere__m_requisition.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `m_requisition`; 27 column(s), 4 declared reference(s); application model `org.compiere.model.X_M_Requisition`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_requisition.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_requisition.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
