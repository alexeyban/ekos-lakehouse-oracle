---
title: "DUAL"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.42d0ff
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# DUAL

Area [OTHER](../../../source/data-model/other/index.md) · class **unclassified** (proposed) · from DDL (postgres)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `dummy` | CHAR |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.server` | read |  |  |
| component | `org.compiere.db.oracle.provider` | read |  |  |
| routine | [InvoiceopenToDate](../../../source/logic/invoiceopentodate.md) | read |  |  |
| routine | [InvoicepaidToDate](../../../source/logic/invoicepaidtodate.md) | read |  |  |
| routine | [invoiceOpen](../../../source/logic/invoiceopen.md) | read |  |  |
| routine | [invoicePaid](../../../source/logic/invoicepaid.md) | read |  |  |
| routine | [nextBusinessDay](../../../source/logic/nextbusinessday.md) | read |  |  |
| routine | [paymentAllocated](../../../source/logic/paymentallocated.md) | read |  |  |
| routine | [paymentAvailable](../../../source/logic/paymentavailable.md) | read |  |  |
| routine | [paymentTermDiscount](../../../source/logic/paymenttermdiscount.md) | read |  |  |

## Schema history

1 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-06-07T21:07 | iD11 | `drop_table` |  | IDEMPIERE-6166 |

## Notes

<!-- ekos:manual id="table.dual.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
