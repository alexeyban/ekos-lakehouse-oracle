---
title: "adempiere.invoiceopentodate()"
order: 37
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.e0f516
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.invoiceopentodate()

A plpgsql function of the source database: it reads 5 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/invoiceopentodate(p_c_invoice_id numeric, p_c_invoicepayschedule_id numeric, p_dateacct date)`
- language: plpgsql · fidelity: statements · statements recovered: 23
- arguments: `p_c_invoice_id numeric, p_c_invoicepayschedule_id numeric, p_dateacct date`
- returns: `numeric`
- also defined in `postgres://idempiere-db/adempiere/function/invoiceopentodate(p_c_invoice_id numeric, p_c_invoicepayschedule_id numeric, p_dateacct timestamp with time zone)` (postgres)

**Reads:** [C_ALLOCATIONHDR](../../source/data-model/c/c_allocationhdr.md), [C_ALLOCATIONLINE](../../source/data-model/c/c_allocationline.md), [C_CURRENCY](../../source/data-model/c/c_currency.md), [C_INVOICEPAYSCHEDULE](../../source/data-model/c/c_invoicepayschedule.md), `C_INVOICE_V`

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 20 | `block` |  |  |
| 21 | · `sql` |  | c_invoice_v |
| 29 | · `return` |  |  |
| 33 | `sql` |  | c_currency |
| 38 | `sql` |  |  |
| 41 | `loop` |  | c_allocationhdr, c_allocationline |
| 51 | · `assign` |  |  |
| 52 | · `assign` |  |  |
| 60 | `if` | `(p_C_InvoicePaySchedule_ID > 0)` |  |
| 61 | · `assign` |  |  |
| 62 | · `loop` |  | c_invoicepayschedule |
| 66 | · · `if` | `(invoiceschedule.C_InvoicePaySchedule_ID = p_C_InvoicePaySchedule_ID)` |  |
| 67 | · · · `assign` |  |  |
| 68 | · · · `if` | `(invoiceschedule.DueAmt - v_Remaining < 0)` |  |
| 69 | · · · · `assign` |  |  |
| 73 | · · · `assign` |  |  |
| 74 | · · · `if` | `(v_Remaining < 0)` |  |
| 75 | · · · · `assign` |  |  |
| 81 | · `assign` |  |  |
| 86 | `if` | `(v_TotalOpenAmt > -v_Min AND v_TotalOpenAmt < v_Min)` |  |
| 87 | · `assign` |  |  |
| 91 | `assign` |  |  |
| 93 | `return` |  |  |

