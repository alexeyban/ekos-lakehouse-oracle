---
title: "Payment (c_payment)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.9e995f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Payment (c_payment)

Payment (`c_payment`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_payment.md#what-it-is" facts="40c0a220d89cb213" status="template" -->
One row is one payment, identified by `c_payment_id`.
<!-- /ekos:narrated -->

## Lifecycle

A payment moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 14 of 102 columns; every column is on the [reference page](../../source/data-model/c/c_payment.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Payment | `c_payment_id` | Payment identifier |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Document Type | `c_doctype_id` | → Document Type |
| refers to | Bank Account | `c_bankaccount_id` | → Bank Account |
| refers to | Business Partner | `c_bpartner_id` | → Business Partner |
| refers to | Invoice | `c_invoice_id` | → Invoice |
| money | Payment amount | `payamt` | Amount being paid |
| money | Discount Amount | `discountamt` | Calculated amount of discount |
| money | Write-off Amount | `writeoffamt` | Amount to write-off |
| money | Tax Amount | `taxamt` | Tax Amount for a document |
| dates | Transaction Date | `datetrx` | Transaction Date |
| dates | Account Date | `dateacct` | Accounting Date |
| codes | Transaction Type | `trxtype` | `A` Authorization, `C` Credit (Payment), `D` Delayed Capture, `F` Voice Authorization, and 2 more |
| codes | Tender type | `tendertype` | `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, and 2 more |

15 yes/no flags (`Y`/`N`, booleans in silver): Receipt (`isreceipt`), Approved (`isapproved`), Process Now (`processing`), Reconciled (`isreconciled`), Allocated (`isallocated`), Online Access (`isonline`) and 9 more.

## Relationships

A payment may refer to a [bank transfer](../../guide/entities/c_banktransfer.md) (`c_banktransfer_id`). A payment may refer to a [business partner](../../guide/entities/c_bpartner.md) (`c_bpartner_id`). A payment may refer to a [deposit batch](../../guide/entities/c_depositbatch.md) (`c_depositbatch_id`). A payment may refer to an [invoice](../../guide/entities/c_invoice.md) (`c_invoice_id`). A payment may refer to an [order](../../guide/entities/c_order.md) (`c_order_id`). It refers to 15 more tables. 19 table(s) point to it, among them invoice, order, buyer funds, seller funds, allocation line, bank statement line and 13 more.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_PAYMENT` (full load), conformed in silver as [ADEMPIERE__C_PAYMENT](../../target/silver/tables/adempiere__c_payment.md) ([how it is built](../../target/transformations/TR-461-adempiere__c_payment.md)). No gold mart reads it yet.

## Watch out

Columns that may hold personal data: `creditcardtype` may hold personal data (payment card); `creditcardnumber` may hold personal data (payment card); `creditcardvv` may hold personal data (payment card); `creditcardexpmm` may hold personal data (payment card); `creditcardexpyy` may hold personal data (payment card); `a_street` may hold personal data (postal address); `a_ident_ssn` may hold personal data (national id); `a_email` may hold personal data (email); `customeraddressid` may hold personal data (postal address); `iban` may hold personal data (bank account). Masking is decided per column in the lakehouse settings.

The application requires `c_bpartner_id` but the database allows NULL there: rows written outside the application may lack them.

4 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `c_payment`; 102 column(s), 21 declared reference(s); application model `org.compiere.model.X_C_Payment`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_payment.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_payment.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
