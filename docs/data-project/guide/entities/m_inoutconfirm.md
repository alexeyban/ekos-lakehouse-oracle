---
title: "Ship/Receipt Confirmation (m_inoutconfirm)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.20d8a7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Ship/Receipt Confirmation (m_inoutconfirm)

Ship/Receipt Confirmation (`m_inoutconfirm`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_inoutconfirm.md#what-it-is" facts="6422a09491f61fbf" status="template" -->
One row is one Ship/Receipt confirmation, identified by `m_inoutconfirm_id`.
<!-- /ekos:narrated -->

## Lifecycle

A Ship/Receipt confirmation moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 9 of 25 columns; every column is on the [reference page](../../source/data-model/m/m_inoutconfirm.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Ship/Receipt Confirmation | `m_inoutconfirm_id` | Material Shipment or Receipt Confirmation |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Shipment/Receipt | `m_inout_id` | → Shipment/Receipt |
| refers to | Phys.Inventory | `m_inventory_id` | → Phys.Inventory |
| refers to | Invoice | `c_invoice_id` | → Invoice |
| money | Approval Amount | `approvalamt` | Document Approval Amount |
| codes | Confirmation Type | `confirmtype` | `DS` Drop Ship Confirm, `PC` Pick/QA Confirm, `SC` Ship/Receipt Confirm, `XC` Customer Confirmation, and 1 more |
| codes | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| codes | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |

5 yes/no flags (`Y`/`N`, booleans in silver): Approved (`isapproved`), Process Now (`processing`), Processed (`processed`), Cancelled (`iscancelled`), In Dispute (`isindispute`).

## Relationships

Each Ship/Receipt confirmation belongs to one [Shipment/Receipt](../../guide/entities/m_inout.md) (`m_inout_id`). A Ship/Receipt confirmation may refer to an [invoice](../../guide/entities/c_invoice.md) (`c_invoice_id`). A Ship/Receipt confirmation may refer to a [Phys.Inventory](../../guide/entities/m_inventory.md) (`m_inventory_id`). 1 table(s) point to it, among them Ship/Receipt confirmation line.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_INOUTCONFIRM` (incremental load), conformed in silver as [ADEMPIERE__M_INOUTCONFIRM](../../target/silver/tables/adempiere__m_inoutconfirm.md) ([how it is built](../../target/transformations/TR-645-adempiere__m_inoutconfirm.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `m_inoutconfirm`; 25 column(s), 3 declared reference(s); application model `org.compiere.model.X_M_InOutConfirm`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_inoutconfirm.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_inoutconfirm.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
