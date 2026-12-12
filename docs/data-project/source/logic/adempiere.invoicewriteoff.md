---
title: "adempiere.invoicewriteoff()"
order: 40
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.f9f1e8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.invoicewriteoff()

A plpgsql function of the source database: it reads 1 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/invoicewriteoff(p_c_invoice_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 7
- arguments: `p_c_invoice_id numeric`
- returns: `numeric`

**Reads:** [C_INVOICE](../../source/data-model/c/c_invoice.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 12 | `sql` |  | c_invoice |
| 13 | `assign` |  |  |
| 14 | `if` | `LENGTH(custom_function) > 0` |  |
| 16 | · `assign` |  |  |
| 17 | · `dynamic_execute` |  |  |
| 19 | · `assign` |  |  |
| 21 | `return` |  |  |

