---
title: "adempiere.acctbalance()"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.af851c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.acctbalance()

A plpgsql function of the source database: it reads 1 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/acctbalance(p_account_id numeric, p_amtdr numeric, p_amtcr numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 12
- arguments: `p_account_id numeric, p_amtdr numeric, p_amtcr numeric`
- returns: `numeric`

**Reads:** [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md)

## Statements

| line | statement | condition |
|---|---|---|
| 6 | `block` |  |
| 12 | · `assign` |  |
| 14 | · `if` | `(p_Account_ID > 0)` |
| 15 | · · `sql` |  |
| 21 | · · `if` | `(v_AccountSign='N')` |
| 22 | · · · `if` | `(v_AccountType IN ('A','E'))` |
| 23 | · · · · `assign` |  |
| 25 | · · · · `assign` |  |
| 30 | · · `if` | `(v_AccountSign = 'C')` |
| 31 | · · · `assign` |  |
| 35 | · `return` |  |
| 38 | · `return` |  |

reads is given for 1 of 12 rows only: 15 (c_elementvalue).

