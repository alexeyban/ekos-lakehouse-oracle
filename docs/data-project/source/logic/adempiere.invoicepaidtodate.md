---
title: "adempiere.invoicepaidtodate()"
order: 39
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.207bd5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.invoicepaidtodate()

A plpgsql function of the source database: it reads 3 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/invoicepaidtodate(p_c_invoice_id numeric, p_c_currency_id numeric, p_multiplierap numeric, p_dateacct timestamp with time zone)`
- language: plpgsql · fidelity: statements · statements recovered: 10
- arguments: `p_c_invoice_id numeric, p_c_currency_id numeric, p_multiplierap numeric, p_dateacct timestamp with time zone`
- returns: `numeric`

**Reads:** [C_ALLOCATIONHDR](../../source/data-model/c/c_allocationhdr.md), [C_ALLOCATIONLINE](../../source/data-model/c/c_allocationline.md), [C_CURRENCY](../../source/data-model/c/c_currency.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 13 | `sql` |  | c_currency |
| 18 | `sql` |  |  |
| 21 | `if` | `(p_MultiplierAP IS NOT NULL)` |  |
| 22 | · `assign` |  |  |
| 25 | `loop` |  | c_allocationhdr, c_allocationline |
| 31 | · `assign` |  |  |
| 37 | `if` | `(v_PaymentAmt > -v_Min AND v_PaymentAmt < v_Min)` |  |
| 38 | · `assign` |  |  |
| 42 | `assign` |  |  |
| 44 | `return` |  |  |

