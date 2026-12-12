---
title: "adempiere.paymentavailable()"
order: 49
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.f6a7d8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.paymentavailable()

A plpgsql function of the source database: it reads 5 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/paymentavailable(p_c_payment_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 13
- arguments: `p_c_payment_id numeric`
- returns: `numeric`

**Reads:** [C_ALLOCATIONHDR](../../source/data-model/c/c_allocationhdr.md), [C_ALLOCATIONLINE](../../source/data-model/c/c_allocationline.md), [C_CURRENCY](../../source/data-model/c/c_currency.md), [C_PAYMENT](../../source/data-model/c/c_payment.md), `C_PAYMENT_V`

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 31 | `sql` |  | c_payment |
| 35 | `if` | `(v_Amt IS NOT NULL)` |  |
| 36 | · `return` |  |  |
| 40 | `sql` |  | c_payment_v |
| 46 | `sql` |  | c_currency |
| 51 | `sql` |  |  |
| 54 | `loop` |  | c_allocationhdr, c_allocationline |
| 61 | · `assign` |  |  |
| 62 | · `assign` |  |  |
| 67 | `if` | `(v_AvailableAmt > -v_Min AND v_AvailableAmt < v_Min)` |  |
| 68 | · `assign` |  |  |
| 72 | `assign` |  |  |
| 74 | `return` |  |  |

