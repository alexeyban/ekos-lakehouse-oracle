---
title: "Shipment/Receipt (m_inout)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.f516e3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Shipment/Receipt (m_inout)

Shipment/Receipt (`m_inout`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_inout.md#what-it-is" facts="075d9ea2731c166f" status="template" -->
One row is one shipment/Receipt, identified by `m_inout_id`. Sales Transaction (`issotrx`) splits the records: `Y` is a sales shipment/Receipt, `N` a purchase shipment/Receipt — filter on it to count one side only.
<!-- /ekos:narrated -->

## Lifecycle

A shipment/Receipt moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 14 of 78 columns; every column is on the [reference page](../../source/data-model/m/m_inout.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Shipment/Receipt | `m_inout_id` | Material Shipment Document |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Document Type | `c_doctype_id` | → C doctype |
| refers to | Order | `c_order_id` | → C order |
| refers to | Business Partner | `c_bpartner_id` | → C bpartner |
| refers to | Partner Location | `c_bpartner_location_id` | → C bpartner location |
| money | Freight Amount | `freightamt` | Freight Amount |
| money | Charge amount | `chargeamt` | Charge Amount |
| dates | Date Ordered | `dateordered` | Date of Order |
| dates | Movement Date | `movementdate` | Date a product was moved in or out of inventory |
| dates | Account Date | `dateacct` | Accounting Date |
| dates | Date Printed | `dateprinted` | Date the document was printed. |
| status | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |
| status | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |

11 yes/no flags (`Y`/`N`, booleans in silver): Sales Transaction (`issotrx`), Posted (`posted`), Process Now (`processing`), Processed (`processed`), Printed (`isprinted`), Send EMail (`sendemail`) and 5 more.

## Relationships

Each shipment/Receipt refers to a [c bpartner](../../guide/entities/c_bpartner.md) in 3 roles (`c_bpartner_id`, `dropship_bpartner_id`, `returnbpartner_id`). A shipment/Receipt may refer to a [c invoice](../../guide/entities/c_invoice.md) (`c_invoice_id`). A shipment/Receipt may refer to a [c order](../../guide/entities/c_order.md) (`c_order_id`). A shipment/Receipt may refer to a [c project](../../guide/entities/c_project.md) (`c_project_id`). A shipment/Receipt may refer to a [m rma](../../guide/entities/m_rma.md) (`m_rma_id`). It refers to 10 more tables. A shipment/Receipt has many lines (`M_INOUTLINE`). 7 table(s) point to it, among them m inoutconfirm, m package, m rma, c landedcost, m shippingtransaction, r request and 1 more.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_INOUT` (incremental load), conformed in silver as [ADEMPIERE__M_INOUT](../../target/silver/tables/adempiere__m_inout.md) ([how it is built](../../target/transformations/TR-644-adempiere__m_inout.md)). No gold mart reads it yet.

## Watch out

Columns that may hold personal data: `sendemail` is named like personal data (email) but is a yes/no flag; `isalternatereturnaddress` is named like personal data (postal address) but is a yes/no flag. Masking is decided per column in the lakehouse settings.

2 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `m_inout`; 78 column(s), 16 declared reference(s); application model `org.compiere.model.X_M_InOut`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_inout.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_inout.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
