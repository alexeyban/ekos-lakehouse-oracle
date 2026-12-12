---
title: "adempiere.paymentallocated()"
order: 48
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.cd0094
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.paymentallocated()

A plpgsql function of the source database: it reads 4 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/paymentallocated(p_c_payment_id numeric, p_c_currency_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 11
- arguments: `p_c_payment_id numeric, p_c_currency_id numeric`
- returns: `numeric`

**Reads:** [C_ALLOCATIONHDR](../../source/data-model/c/c_allocationhdr.md), [C_ALLOCATIONLINE](../../source/data-model/c/c_allocationline.md), [C_CURRENCY](../../source/data-model/c/c_currency.md), [C_PAYMENT](../../source/data-model/c/c_payment.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 35 | `sql` |  | c_currency |
| 40 | `sql` |  |  |
| 43 | `sql` |  | c_payment |
| 48 | `if` | `(v_PayAmt IS NOT NULL)` |  |
| 49 | · `return` |  |  |
| 53 | `loop` |  | c_allocationhdr, c_allocationline |
| 60 | · `assign` |  |  |
| 65 | `if` | `(v_AllocatedAmt > -v_Min AND v_AllocatedAmt < v_Min)` |  |
| 66 | · `assign` |  |  |
| 70 | `assign` |  |  |
| 72 | `return` |  |  |

