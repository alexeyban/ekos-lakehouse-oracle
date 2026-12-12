---
title: "DUAL"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7846a7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# DUAL

Area [OTHER](../../../source/data-model/other/index.md) · class **unclassified** (proposed) · from DDL (postgres)

## Columns

1 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `dummy` |  | CHAR |  |  |  |  |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 12 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.server` |
| component | `org.compiere.db.oracle.provider` |
| routine | [InvoiceopenToDate](../../../source/logic/invoiceopentodate.md) |
| routine | [InvoicepaidToDate](../../../source/logic/invoicepaidtodate.md) |
| routine | [invoiceOpen](../../../source/logic/invoiceopen.md) |
| routine | [invoicePaid](../../../source/logic/invoicepaid.md) |
| routine | [nextBusinessDay](../../../source/logic/nextbusinessday.md) |
| routine | [paymentAllocated](../../../source/logic/paymentallocated.md) |
| routine | [paymentAvailable](../../../source/logic/paymentavailable.md) |
| routine | [paymentTermDiscount](../../../source/logic/paymenttermdiscount.md) |

## Schema history

1 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-06-07T21:07 | iD11 | `drop_table` |  | IDEMPIERE-6166 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.dual.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
