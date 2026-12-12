---
title: "charAt()"
order: 93
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.731a94
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# charAt()

A plpgsql function of the source database: it touches no table, returns `VARCHAR`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/postgresql/functions/charAt.sql`
- language: plpgsql · fidelity: statements · statements recovered: 1
- arguments: `IN VARCHAR, -- $1 the string<br> IN INTEGER -- $2 the position`
- returns: `VARCHAR`
- also defined in `db/oracle/functions/charAt.sql` (plsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `migration-historic/331b-340s/postgresql/112_BF1907259.sql` (plpgsql)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 30 | `return` |  |  |  |

