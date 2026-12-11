---
title: "adempiere.acctbalance()"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.8b4f4f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# adempiere.acctbalance()

- defined in: `postgres://idempiere-db/adempiere/function/acctbalance(p_account_id numeric, p_amtdr numeric, p_amtcr numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 12 · unrecovered: 0
- arguments: `p_account_id numeric, p_amtdr numeric, p_amtcr numeric`
- returns: `numeric`

**Reads:** [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 6 | `block` |  |  |  |
| 12 | · `assign` |  |  |  |
| 14 | · `if` | `(p_Account_ID > 0)` |  |  |
| 15 | · · `sql` |  | c_elementvalue |  |
| 21 | · · `if` | `(v_AccountSign='N')` |  |  |
| 22 | · · · `if` | `(v_AccountType IN ('A','E'))` |  |  |
| 23 | · · · · `assign` |  |  |  |
| 25 | · · · · `assign` |  |  |  |
| 30 | · · `if` | `(v_AccountSign = 'C')` |  |  |
| 31 | · · · `assign` |  |  |  |
| 35 | · `return` |  |  |  |
| 38 | · `return` |  |  |  |

