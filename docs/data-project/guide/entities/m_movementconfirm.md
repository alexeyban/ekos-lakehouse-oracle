---
title: "Move Confirm (m_movementconfirm)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.0d823f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Move Confirm (m_movementconfirm)

Move Confirm (`m_movementconfirm`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_movementconfirm.md#what-it-is" facts="b9b06c156d8a2991" status="template" -->
One row is one move confirm, identified by `m_movementconfirm_id`.
<!-- /ekos:narrated -->

## Lifecycle

A move confirm moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 7 of 19 columns; every column is on the [reference page](../../source/data-model/m/m_movementconfirm.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Move Confirm | `m_movementconfirm_id` | Inventory Move Confirmation |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Inventory Move | `m_movement_id` | → Inventory Move |
| refers to | Phys.Inventory | `m_inventory_id` | → Phys.Inventory |
| money | Approval Amount | `approvalamt` | Document Approval Amount |
| codes | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |
| codes | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |

3 yes/no flags (`Y`/`N`, booleans in silver): Approved (`isapproved`), Process Now (`processing`), Processed (`processed`).

## Relationships

Each move confirm belongs to one [inventory move](../../guide/entities/m_movement.md) (`m_movement_id`). A move confirm may refer to a [Phys.Inventory](../../guide/entities/m_inventory.md) (`m_inventory_id`). 1 table(s) point to it, among them move line confirm.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_MOVEMENTCONFIRM` (incremental load), conformed in silver as [ADEMPIERE__M_MOVEMENTCONFIRM](../../target/silver/tables/adempiere__m_movementconfirm.md) ([how it is built](../../target/transformations/TR-660-adempiere__m_movementconfirm.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `m_movementconfirm`; 19 column(s), 2 declared reference(s); application model `org.compiere.model.X_M_MovementConfirm`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_movementconfirm.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_movementconfirm.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
