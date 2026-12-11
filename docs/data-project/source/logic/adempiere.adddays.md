---
title: "adempiere.adddays()"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.b18b89
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# adempiere.adddays()

- defined in: `postgres://idempiere-db/adempiere/function/adddays(datetime timestamp with time zone, days numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 3 · unrecovered: 0
- arguments: `datetime timestamp with time zone, days numeric`
- returns: `timestamp with time zone`
- also defined in `postgres://idempiere-db/adempiere/function/adddays(inter interval, days numeric)` (postgres)
- also defined in `migration-historic/330-331b/postgresql/044_BF_1824260.sql` (plpgsql)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 7 | `if` | `datetime is null or days is null` |  |  |
| 8 | · `return` |  |  |  |
| 10 | `return` |  |  |  |

