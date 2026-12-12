---
title: "adempiere.invoicediscount()"
order: 35
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.d3a307
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.invoicediscount()

A plpgsql function of the source database: it reads 3 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/invoicediscount(p_c_invoice_id numeric, p_paydate timestamp with time zone, p_c_invoicepayschedule_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 14
- arguments: `p_c_invoice_id numeric, p_paydate timestamp with time zone, p_c_invoicepayschedule_id numeric`
- returns: `numeric`

**Reads:** [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md), [C_INVOICE](../../source/data-model/c/c_invoice.md), [C_INVOICEPAYSCHEDULE](../../source/data-model/c/c_invoicepayschedule.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 24 | `block` |  |  |
| 36 | · `sql` |  | ad_clientinfo, c_invoice |
| 45 | · `if` | `(v_IsDiscountLineAmt = 'Y')` |  |
| 46 | · · `assign` |  |  |
| 48 | · · `assign` |  |  |
| 52 | · `if` | `(v_Amount = 0)` |  |
| 53 | · · `return` |  |  |
| 55 | · `if` | `(p_PayDate IS NOT NULL)` |  |
| 56 | · · `assign` |  |  |
| 60 | · `if` | `(v_IsPayScheduleValid='Y' AND p_C_InvoicePaySchedule_ID > 0)` |  |
| 61 | · · `sql` |  | c_invoicepayschedule |
| 67 | · · `return` |  |  |
| 71 | · `return` |  |  |
| 76 | · `return` |  |  |

