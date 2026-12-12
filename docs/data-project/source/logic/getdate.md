---
title: "getdate()"
order: 118
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.3e1976
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# getdate()

A plsql function of the source database: it touches no table, returns `DATE`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/oracle/functions/getDate.sql`
- language: plsql · fidelity: statements · statements recovered: 1
- returns: `DATE`
- also defined in `migration/i7.1z/postgresql/202003022200_IDEMPIERE-4177.sql` (plpgsql)
- also defined in `db/postgresql/functions/getDate.sql` (plpgsql)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 5 | `return` |  |  |  |

