---
title: "toTableOfVarchar2()"
order: 151
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.750483
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# toTableOfVarchar2()

A plsql function of the source database: it touches no table, returns `TABLE_OF_VARCHAR2`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration/i7.1/oracle/201912282330_IDEMPIERE-3413.sql`
- language: plsql · fidelity: statements · statements recovered: 4
- arguments: `p_list IN VARCHAR2`
- returns: `TABLE_OF_VARCHAR2`
- also defined in `db/oracle/functions/toTableOfVarchar2.sql` (plsql)

## Statements

| line | statement |
|---|---|
| 14 | `loop` |
| 19 | · `perform` |
| 20 | · `assign` |
| 22 | `return` |

