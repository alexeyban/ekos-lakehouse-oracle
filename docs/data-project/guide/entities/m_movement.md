---
title: "Inventory Move (m_movement)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.9a14d5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Inventory Move (m_movement)

Inventory Move (`m_movement`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_movement.md#what-it-is" facts="39f0e34cf14abf06" status="template" -->
One row is one inventory move, identified by `m_movement_id`.
<!-- /ekos:narrated -->

## Lifecycle

An inventory move moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 14 of 47 columns; every column is on the [reference page](../../source/data-model/m/m_movement.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Inventory Move | `m_movement_id` | Movement of Inventory |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Project | `c_project_id` | → Project |
| refers to | Campaign | `c_campaign_id` | → Campaign |
| refers to | Activity | `c_activity_id` | → Activity |
| refers to | User Element List 1 | `user1_id` | → Account Element |
| money | Approval Amount | `approvalamt` | Document Approval Amount |
| money | Charge amount | `chargeamt` | Charge Amount |
| money | Freight Amount | `freightamt` | Freight Amount |
| dates | Movement Date | `movementdate` | Date a product was moved in or out of inventory |
| dates | Date Received | `datereceived` | Date a product was received |
| codes | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |
| codes | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| codes | Freight Cost Rule | `freightcostrule` | `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, and 1 more |

5 yes/no flags (`Y`/`N`, booleans in silver): Posted (`posted`), Processed (`processed`), Process Now (`processing`), In Transit (`isintransit`), Approved (`isapproved`).

## Relationships

An inventory move may refer to a [business partner](../../guide/entities/c_bpartner.md) (`c_bpartner_id`). An inventory move may refer to a [project](../../guide/entities/c_project.md) (`c_project_id`). An inventory move may refer to a [distribution order](../../guide/entities/dd_order.md) (`dd_order_id`). Each inventory move belongs to one document type (`c_doctype_id`). An inventory move may refer to an activity (`c_activity_id`). It refers to 8 more tables. An inventory move has many lines (`M_MOVEMENTLINE`). 2 table(s) point to it, among them move confirm, i movement.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_MOVEMENT` (full load), conformed in silver as [ADEMPIERE__M_MOVEMENT](../../target/silver/tables/adempiere__m_movement.md) ([how it is built](../../target/transformations/TR-659-adempiere__m_movement.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

2 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `m_movement`; 47 column(s), 14 declared reference(s); application model `org.compiere.model.X_M_Movement`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_movement.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_movement.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
