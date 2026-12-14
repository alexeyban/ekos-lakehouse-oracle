---
title: "Business Partner (c_bpartner)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.ed16cf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Business Partner (c_bpartner)

Business Partner (`c_bpartner`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_bpartner.md#what-it-is" facts="2e0916cdccbb6fa0" status="template" -->
One row is one business partner, identified by `c_bpartner_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 14 of 74 columns; every column is on the [reference page](../../source/data-model/c/c_bpartner.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Business Partner | `c_bpartner_id` | Identifies a Business Partner |
| identity | Search Key | `value` | Search key for the record in the format required - must be unique |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| refers to | Business Partner Group | `c_bp_group_id` | → Business Partner Group |
| refers to | Language | `ad_language` | → Language ID |
| refers to | Invoice Schedule | `c_invoiceschedule_id` | → Invoice Schedule |
| refers to | Payment Term | `c_paymentterm_id` | → Payment Term |
| money | Acquisition Cost | `acqusitioncost` | The cost of gaining the prospect as a customer |
| money | Price List | `m_pricelist_id` | → Price List |
| money | Purchase Price List | `po_pricelist_id` | → Price List |
| money | Open Balance | `totalopenbalance` | Total Open Balance Amount in primary Accounting Currency |
| dates | First Sale | `firstsale` | Date of First Sale |
| dates | Dunning Grace Date | `dunninggrace` | Dunning Grace Date |
| codes | Payment Rule | `paymentrule` | `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, and 3 more |

13 yes/no flags (`Y`/`N`, booleans in silver): Summary Level (`issummary`), One time transaction (`isonetime`), Prospect (`isprospect`), Vendor (`isvendor`), Customer (`iscustomer`), Employee (`isemployee`) and 7 more.

## Relationships

Each business partner refers to a [discount schema](../../guide/entities/m_discountschema.md) in 2 roles (`m_discountschema_id`, `po_discountschema_id`). Each business partner belongs to one business partner group (`c_bp_group_id`). A business partner may refer to a 1099 box (`default1099box_id`). A business partner may refer to a dunning (`c_dunning_id`). A business partner may refer to a greeting (`c_greeting_id`). It refers to 10 more tables. 103 table(s) point to it, among them bank transfer, commission, invoice, order, sales order line, payment and 97 more.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_BPARTNER` (incremental load), conformed in silver as [ADEMPIERE__C_BPARTNER](../../target/silver/tables/adempiere__c_bpartner.md) ([how it is built](../../target/transformations/TR-370-adempiere__c_bpartner.md)). Read by the mart(s) [gold__orders_per_customer](../../target/gold/marts/orders_per_customer.md), [gold__sales_by_month](../../target/gold/marts/sales_by_month.md).

## Watch out

Columns that may hold personal data: `sendemail` is named like personal data (email) but is a yes/no flag. Masking is decided per column in the lakehouse settings.

The application requires `so_creditlimit`, `so_creditused` but the database allows NULL there: rows written outside the application may lack them.

2 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `c_bpartner`; 74 column(s), 16 declared reference(s); application model `org.compiere.model.X_C_BPartner`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_bpartner.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_bpartner.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
