---
title: "subtractdays()"
order: 149
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.14b98f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# subtractdays()

A plpgsql function of the source database: it touches no table, returns `integer`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration/i7.1z/postgresql/202008171626_IDEMPIERE-4426.sql`
- language: plpgsql · fidelity: statements · statements recovered: 1
- arguments: `in inter interval, in days numeric`
- returns: `integer`
- also defined in `migration/i7.1z/postgresql/202008171626_IDEMPIERE-4426.sql` (plpgsql)
- also defined in `db/postgresql/functions/addDays.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `db/postgresql/functions/addDays.sql` (plpgsql)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 58 | `return` |  |  |  |

