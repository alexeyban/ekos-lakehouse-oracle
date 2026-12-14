---
title: "Distribution Order (dd_order)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.d5605f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Distribution Order (dd_order)

Distribution Order (`dd_order`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/dd_order.md#what-it-is" facts="8194ff9c16de7c0a" status="template" -->
One row is one distribution order, identified by `dd_order_id`. Sales Transaction (`issotrx`) splits the records: `Y` is a sales distribution order, `N` a purchase distribution order — filter on it to count one side only.
<!-- /ekos:narrated -->

## Lifecycle

A distribution order moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 14 of 64 columns; every column is on the [reference page](../../source/data-model/dd/dd_order.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Document No | `documentno` | Document sequence number of the document |
| identity | Distribution Order | `dd_order_id` | Distribution Order |
| refers to | Trx Organization | `ad_orgtrx_id` | → Organization |
| refers to | User/Contact | `ad_user_id` | → User/Contact |
| refers to | Activity | `c_activity_id` | → Activity |
| refers to | Business Partner | `c_bpartner_id` | → Business Partner |
| money | Charge amount | `chargeamt` | Charge Amount |
| money | Freight Amount | `freightamt` | Freight Amount |
| dates | Date Ordered | `dateordered` | Date of Order |
| dates | Date Printed | `dateprinted` | Date the document was printed. |
| dates | Date Promised | `datepromised` | Date Order was promised |
| dates | Date Received | `datereceived` | Date a product was received |
| codes | Delivery Rule | `deliveryrule` | `A` Availability, `F` Force, `L` Complete Line, `M` Manual, and 2 more |
| codes | Delivery Via | `deliveryviarule` | `D` Delivery, `P` Pickup, `S` Shipper |

12 yes/no flags (`Y`/`N`, booleans in silver): Approved (`isapproved`), Delivered (`isdelivered`), Drop Shipment (`isdropship`), In Dispute (`isindispute`), In Transit (`isintransit`), Printed (`isprinted`) and 6 more.

## Relationships

Each distribution order belongs to one [business partner](../../guide/entities/c_bpartner.md) (`c_bpartner_id`). A distribution order may refer to an [invoice](../../guide/entities/c_invoice.md) (`c_invoice_id`). Each distribution order refers to an [order](../../guide/entities/c_order.md) in 2 roles (`c_order_id`, `ref_order_id`). A distribution order may refer to a [project](../../guide/entities/c_project.md) (`c_project_id`). Each distribution order belongs to one partner location (`c_bpartner_location_id`). It refers to 9 more tables. A distribution order has many lines (`DD_ORDERLINE`). 2 table(s) point to it, among them inventory move, material requirement planning.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.DD_ORDER` (incremental load), conformed in silver as [ADEMPIERE__DD_ORDER](../../target/silver/tables/adempiere__dd_order.md) ([how it is built](../../target/transformations/TR-544-adempiere__dd_order.md)). No gold mart reads it yet.

## Watch out

Columns that may hold personal data: `sendemail` is named like personal data (email) but is a yes/no flag. Masking is decided per column in the lakehouse settings.

<details><summary>For engineers</summary>

Physical name `dd_order`; 64 column(s), 14 declared reference(s); application model `org.eevolution.model.X_DD_Order`. Every column, key, code and check: the [reference page](../../source/data-model/dd/dd_order.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.dd_order.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
