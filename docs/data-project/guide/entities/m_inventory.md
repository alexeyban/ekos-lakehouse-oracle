---
title: "Phys.Inventory (m_inventory)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.2f7137
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Phys.Inventory (m_inventory)

Phys.Inventory (`m_inventory`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_inventory.md#what-it-is" facts="9457b66e698657fd" status="template" -->
One row is one Phys.Inventory, identified by `m_inventory_id`.
<!-- /ekos:narrated -->

## Lifecycle

A Phys.Inventory moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 11 of 35 columns; every column is on the [reference page](../../source/data-model/m/m_inventory.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Phys.Inventory | `m_inventory_id` | Parameters for a Physical Inventory |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Warehouse | `m_warehouse_id` | → Warehouse |
| refers to | Perpetual Inventory | `m_perpetualinv_id` | → Perpetual Inventory |
| refers to | Project | `c_project_id` | → Project |
| refers to | Campaign | `c_campaign_id` | → Campaign |
| money | Approval Amount | `approvalamt` | Document Approval Amount |
| dates | Movement Date | `movementdate` | Date a product was moved in or out of inventory |
| codes | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| codes | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |
| codes | Costing Method | `costingmethod` | `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, and 5 more |

4 yes/no flags (`Y`/`N`, booleans in silver): Posted (`posted`), Processed (`processed`), Process Now (`processing`), Approved (`isapproved`).

## Relationships

A Phys.Inventory may refer to a [project](../../guide/entities/c_project.md) (`c_project_id`). Each Phys.Inventory belongs to one document type (`c_doctype_id`). A Phys.Inventory may refer to an activity (`c_activity_id`). A Phys.Inventory may refer to a campaign (`c_campaign_id`). A Phys.Inventory may refer to a currency type (`c_conversiontype_id`). It refers to 5 more tables. A Phys.Inventory has many lines (`M_INVENTORYLINE`). 3 table(s) point to it, among them Ship/Receipt confirmation, move confirm, import inventory.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_INVENTORY` (incremental load), conformed in silver as [ADEMPIERE__M_INVENTORY](../../target/silver/tables/adempiere__m_inventory.md) ([how it is built](../../target/transformations/TR-649-adempiere__m_inventory.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

2 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `m_inventory`; 35 column(s), 11 declared reference(s); application model `org.compiere.model.X_M_Inventory`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_inventory.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_inventory.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
