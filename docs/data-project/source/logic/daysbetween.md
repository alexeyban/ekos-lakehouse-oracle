---
title: "daysBetween()"
order: 102
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.032d9b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# daysBetween()

A plsql function of the source database: it touches no table, returns `NUMBER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/oracle/functions/daysBetween.sql`
- language: plsql · fidelity: statements · statements recovered: 1
- arguments: `p_date1 DATE, p_date2 DATE`
- returns: `NUMBER`
- also defined in `db/postgresql/functions/daysBetween.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 9 | `return` |  |  |  |

