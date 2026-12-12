---
title: "acctBalance()"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.aa957c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# acctBalance()

A plpgsql function of the source database: it reads 1 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql`
- language: plpgsql · fidelity: statements · statements recovered: 12
- arguments: `p_Account_ID numeric, p_AmtDr numeric, p_AmtCr numeric`
- returns: `numeric`
- also defined in `db/postgresql/functions/Acct_Balance.sql` (plpgsql)
- also defined in `db/oracle/functions/Acct_Balance.sql` (plsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)

**Reads:** [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md)

## Statements

| line | statement | condition |
|---|---|---|
| 19 | `block` |  |
| 25 | · `assign` |  |
| 27 | · `if` | `(p_Account_ID > 0)` |
| 28 | · · `sql` |  |
| 34 | · · `if` | `(v_AccountSign='N')` |
| 35 | · · · `if` | `(v_AccountType IN ('A','E'))` |
| 36 | · · · · `assign` |  |
| 38 | · · · · `assign` |  |
| 43 | · · `if` | `(v_AccountSign = 'C')` |
| 44 | · · · `assign` |  |
| 48 | · `return` |  |
| 51 | · `return` |  |

reads is given for 1 of 12 rows only: 28 (c_elementvalue).

