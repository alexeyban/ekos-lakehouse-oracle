---
title: "Invoice (c_invoice)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.09cdc5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Invoice (c_invoice)

Invoice (`c_invoice`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_invoice.md#what-it-is" facts="ba8706056f0e3fd1" status="template" -->
One row is one invoice, identified by `c_invoice_id`. Sales Transaction (`issotrx`) splits the records: `Y` is a sales invoice, `N` a purchase invoice — filter on it to count one side only.
<!-- /ekos:narrated -->

## Lifecycle

An invoice moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The marts that read it ([gold__invoices_by_month](../../target/gold/marts/invoices_by_month.md)) state in their definitions which statuses they count.

## Key fields

The fields a reader needs first, 14 of 72 columns; every column is on the [reference page](../../source/data-model/c/c_invoice.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Invoice | `c_invoice_id` | Invoice Identifier |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Document Type | `c_doctype_id` | → Document Type |
| refers to | Target Document Type | `c_doctypetarget_id` | → Document Type |
| refers to | Order | `c_order_id` | → Order |
| refers to | Sales Representative | `salesrep_id` | → User/Contact |
| money | Charge amount | `chargeamt` | Charge Amount |
| money | Total Lines | `totallines` | Total of all document lines |
| money | Grand Total | `grandtotal` | Total amount of document |
| money | Price List | `m_pricelist_id` | → Price List |
| dates | Date Invoiced | `dateinvoiced` | Date printed on Invoice |
| dates | Date Printed | `dateprinted` | Date the document was printed. |
| dates | Account Date | `dateacct` | Accounting Date |
| dates | Date Ordered | `dateordered` | Date of Order |

16 yes/no flags (`Y`/`N`, booleans in silver): Sales Transaction (`issotrx`), Process Now (`processing`), Processed (`processed`), Posted (`posted`), Approved (`isapproved`), Transferred (`istransferred`) and 10 more.

## Relationships

Each invoice belongs to one [business partner](../../guide/entities/c_bpartner.md) (`c_bpartner_id`). An invoice may refer to an [order](../../guide/entities/c_order.md) (`c_order_id`). An invoice may refer to a [payment](../../guide/entities/c_payment.md) (`c_payment_id`). An invoice may refer to a [project](../../guide/entities/c_project.md) (`c_project_id`). An invoice may refer to an [RMA](../../guide/entities/m_rma.md) (`m_rma_id`). It refers to 15 more tables. An invoice has many lines (`C_INVOICELINE`). 27 table(s) point to it, among them asset addition, asset disposed, payment, distribution order, Shipment/Receipt, Ship/Receipt confirmation and 21 more.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_INVOICE` (full load), conformed in silver as [ADEMPIERE__C_INVOICE](../../target/silver/tables/adempiere__c_invoice.md) ([how it is built](../../target/transformations/TR-436-adempiere__c_invoice.md)). Read by the mart(s) [gold__invoices_by_month](../../target/gold/marts/invoices_by_month.md).

## Watch out

Columns that may hold personal data: `sendemail` is named like personal data (email) but is a yes/no flag. Masking is decided per column in the lakehouse settings.

3 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `c_invoice`; 72 column(s), 21 declared reference(s); application model `org.compiere.model.X_C_Invoice`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_invoice.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_invoice.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
