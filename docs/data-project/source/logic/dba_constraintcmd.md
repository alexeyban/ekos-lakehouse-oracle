---
title: "DBA_ConstraintCmd()"
order: 105
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.3744f6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# DBA_ConstraintCmd()

- defined in: `db/oracle/functions/DBA_ConstraintCmd.sql`
- language: plsql · fidelity: statements · statements recovered: 9 · unrecovered: 0
- arguments: `p_ConstraintName IN VARCHAR2`
- returns: `VARCHAR2`

**Reads:** `USER_CONSTRAINTS`, `USER_CONS_COLUMNS`

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 28 | `sql` |  | user_cons_columns, user_constraints |  |
| 34 | `assign` |  |  |  |
| 38 | `if` | `(v_ConstraintName IS NULL)` |  |  |
| 39 | · `return` |  |  |  |
| 43 | `sql` |  | user_cons_columns, user_constraints |  |
| 49 | `assign` |  |  |  |
| 51 | `if` | `(v_DeleteRule = 'CASCADE')` |  |  |
| 52 | · `assign` |  |  |  |
| 55 | `return` |  |  |  |

