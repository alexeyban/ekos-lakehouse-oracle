---
title: "adempiere.invoiceopen()"
order: 36
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.bfdd00
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.invoiceopen()

A plpgsql function of the source database: it reads 5 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/invoiceopen(p_c_invoice_id numeric, p_c_invoicepayschedule_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 25
- arguments: `p_c_invoice_id numeric, p_c_invoicepayschedule_id numeric`
- returns: `numeric`

**Reads:** [C_ALLOCATIONHDR](../../source/data-model/c/c_allocationhdr.md), [C_ALLOCATIONLINE](../../source/data-model/c/c_allocationline.md), [C_CURRENCY](../../source/data-model/c/c_currency.md), [C_INVOICEPAYSCHEDULE](../../source/data-model/c/c_invoicepayschedule.md), `C_INVOICE_V`

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 48 | `block` |  |  |
| 49 | · `sql` |  | c_invoice_v |
| 55 | · `raise` |  |  |
| 56 | · `return` |  |  |
| 59 | `sql` |  | c_currency |
| 64 | `sql` |  |  |
| 67 | `loop` |  | c_allocationhdr, c_allocationline |
| 76 | · `assign` |  |  |
| 77 | · `assign` |  |  |
| 81 | · `raise` |  |  |
| 85 | `if` | `(p_C_InvoicePaySchedule_ID > 0)` |  |
| 86 | · `assign` |  |  |
| 87 | · `loop` |  | c_invoicepayschedule |
| 94 | · · `if` | `(s.C_InvoicePaySchedule_ID = p_C_InvoicePaySchedule_ID)` |  |
| 95 | · · · `assign` |  |  |
| 96 | · · · `if` | `(s.DueAmt - v_Remaining < 0)` |  |
| 97 | · · · · `assign` |  |  |
| 100 | · · · `assign` |  |  |
| 101 | · · · `if` | `(v_Remaining < 0)` |  |
| 102 | · · · · `assign` |  |  |
| 107 | · `assign` |  |  |
| 112 | `if` | `(v_TotalOpenAmt > -v_Min AND v_TotalOpenAmt < v_Min)` |  |
| 113 | · `assign` |  |  |
| 117 | `assign` |  |  |
| 118 | `return` |  |  |

