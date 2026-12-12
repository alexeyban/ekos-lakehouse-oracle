---
title: "DBA_ConstraintCmd()"
order: 105
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.e31a31
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# DBA_ConstraintCmd()

A plsql function of the source database: it reads 2 table(s) and writes none, returns `VARCHAR2`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/oracle/functions/DBA_ConstraintCmd.sql`
- language: plsql · fidelity: statements · statements recovered: 9
- arguments: `p_ConstraintName IN VARCHAR2`
- returns: `VARCHAR2`

**Reads:** `USER_CONSTRAINTS`, `USER_CONS_COLUMNS`

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 28 | `sql` |  | user_cons_columns, user_constraints |
| 34 | `assign` |  |  |
| 38 | `if` | `(v_ConstraintName IS NULL)` |  |
| 39 | · `return` |  |  |
| 43 | `sql` |  | user_cons_columns, user_constraints |
| 49 | `assign` |  |  |
| 51 | `if` | `(v_DeleteRule = 'CASCADE')` |  |
| 52 | · `assign` |  |  |
| 55 | `return` |  |  |

