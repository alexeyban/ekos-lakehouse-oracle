---
title: "Order (c_order)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.06583a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Order (c_order)

Order (`c_order`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_order.md#what-it-is" facts="70977b60793a1358" status="template" -->
One row is one order, identified by `c_order_id`. Sales Transaction (`issotrx`) splits the records: `Y` is a sales order, `N` a purchase order — filter on it to count one side only.
<!-- /ekos:narrated -->

## Lifecycle

An order moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The marts that read it ([gold__category_region_sales](../../target/gold/marts/category_region_sales.md), [gold__orders_per_customer](../../target/gold/marts/orders_per_customer.md), [gold__sales_by_month](../../target/gold/marts/sales_by_month.md)) state in their definitions which statuses they count.

## Key fields

The fields a reader needs first, 14 of 92 columns; every column is on the [reference page](../../source/data-model/c/c_order.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Order | `c_order_id` | Order |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Document Type | `c_doctype_id` | → Document Type |
| refers to | Target Document Type | `c_doctypetarget_id` | → Document Type |
| refers to | Sales Representative | `salesrep_id` | → User/Contact |
| refers to | Business Partner | `c_bpartner_id` | → Business Partner |
| money | Freight Amount | `freightamt` | Freight Amount |
| money | Charge amount | `chargeamt` | Charge Amount |
| money | Total Lines | `totallines` | Total of all document lines |
| money | Grand Total | `grandtotal` | Total amount of document |
| dates | Date Ordered | `dateordered` | Date of Order |
| dates | Date Promised | `datepromised` | Date Order was promised |
| dates | Date Printed | `dateprinted` | Date the document was printed. |
| dates | Account Date | `dateacct` | Accounting Date |

18 yes/no flags (`Y`/`N`, booleans in silver): Sales Transaction (`issotrx`), Process Now (`processing`), Processed (`processed`), Approved (`isapproved`), Credit Approved (`iscreditapproved`), Delivered (`isdelivered`) and 12 more.

## Relationships

Each order refers to a [business partner](../../guide/entities/c_bpartner.md) in 3 roles (`c_bpartner_id`, `bill_bpartner_id`, `dropship_bpartner_id`). An order may refer to a [payment](../../guide/entities/c_payment.md) (`c_payment_id`). An order may refer to a [project](../../guide/entities/c_project.md) (`c_project_id`). Each order refers to a partner location in 3 roles (`c_bpartner_location_id`, `bill_location_id`, `dropship_location_id`). Each order belongs to one currency (`c_currency_id`). It refers to 18 more tables. An order has many lines (`C_ORDERLINE`). 25 table(s) point to it, among them invoice, payment, distribution order, Shipment/Receipt, RMA, buyer funds and 19 more.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_ORDER` (full load), conformed in silver as [ADEMPIERE__C_ORDER](../../target/silver/tables/adempiere__c_order.md) ([how it is built](../../target/transformations/TR-453-adempiere__c_order.md)). Read by the mart(s) [gold__category_region_sales](../../target/gold/marts/category_region_sales.md), [gold__orders_per_customer](../../target/gold/marts/orders_per_customer.md), [gold__sales_by_month](../../target/gold/marts/sales_by_month.md).

## Watch out

Columns that may hold personal data: `sendemail` is named like personal data (email) but is a yes/no flag. Masking is decided per column in the lakehouse settings.

The application requires `salesrep_id`, `datepromised`, `freightamt` but the database allows NULL there: rows written outside the application may lack them.

5 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `c_order`; 92 column(s), 24 declared reference(s); application model `org.compiere.model.X_C_Order`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_order.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_order.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
