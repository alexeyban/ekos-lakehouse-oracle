---
title: "add_months()"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.320272
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# add_months()

A plpgsql function of the source database: it touches no table, returns `date`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/353a-354a/postgresql/441_BF2710889_Add_Months.sql`
- language: plpgsql · fidelity: statements · statements recovered: 4
- arguments: `in datetime timestamptz, in months numeric`
- returns: `date`
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `migration/i7.1z/postgresql/202008171626_IDEMPIERE-4426.sql` (plpgsql)
- also defined in `db/postgresql/functions/Add_Months.sql` (plpgsql)

## Statements

| line | statement | condition |
|---|---|---|
| 5 | `if` | `datetime is null or months is null` |
| 6 | · `return` |  |
| 8 | `assign` |  |
| 9 | `return` |  |

