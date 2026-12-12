---
title: "DBA_Cleanup()"
order: 104
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.c7d9b1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# DBA_Cleanup()

A plsql function of the source database: it reads 3 table(s) and writes none. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/353a-354a/oracle/457_FR2783860.sql`
- language: plsql · fidelity: statements · statements recovered: 6
- also defined in `db/oracle/procedures/DBA_Cleanup.sql` (plsql)
- also defined in `migration-historic/353a-354a/oracle/456_FR2783860.sql` (plsql)

**Reads:** [AD_TABLE](../../source/data-model/ad/ad_table.md), `USER_TABLES`, `USER_TAB_COLS`

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 19 | `perform` |  |  |
| 32 | `loop` |  | ad_table, user_tab_cols, user_tables |
| 39 | · `dynamic_execute` |  |  |
| 43 | · `if` | `(SQL%ROWCOUNT <> 0)` |  |
| 44 | · · `perform` |  |  |
| 87 | `sql` |  |  |

