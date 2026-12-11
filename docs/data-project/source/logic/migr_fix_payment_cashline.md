---
title: "migr_fix_payment_cashline()"
order: 129
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.a8e961
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# migr_fix_payment_cashline()

- defined in: `migration-historic/340s-351a/postgresql/166_BF_1866214_cont064.sql`
- language: plpgsql · fidelity: statements · statements recovered: 3 · unrecovered: 0
- returns: `void`

**Reads:** [C_CASH](../../source/data-model/c/c_cash.md), [C_CASHLINE](../../source/data-model/c/c_cashline.md), [C_PAYMENT](../../source/data-model/c/c_payment.md)

**Writes:** [C_CASHLINE](../../source/data-model/c/c_cashline.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 11 | `loop` |  | c_cash, c_cashline |  |
| 17 | · `loop` |  | c_payment |  |
| 27 | · · `sql` |  |  | c_cashline |

