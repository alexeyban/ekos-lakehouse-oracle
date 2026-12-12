---
title: "delete_ad_archive_binary()"
order: 108
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.b581cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# delete_ad_archive_binary()

A plpgsql function of the source database: it touches no table, returns `TRIGGER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration/iD12/postgresql/202506020100_IDEMPIERE-6564.sql`
- language: plpgsql · fidelity: statements · statements recovered: 3
- returns: `TRIGGER`
- also defined in `db/postgresql/functions/delete_ad_archive_binary.sql` (plpgsql)

## Statements

| line | statement | condition |
|---|---|---|
| 9 | `if` | `OLD.binarydata IS NOT NULL AND OLD.binarydata <> 0` |
| 10 | · `perform` |  |
| 12 | `return` |  |

