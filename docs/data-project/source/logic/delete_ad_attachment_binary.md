---
title: "delete_ad_attachment_binary()"
order: 109
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.3e2edb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# delete_ad_attachment_binary()

A plpgsql function of the source database: it touches no table, returns `TRIGGER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration/iD12/postgresql/202506210625_IDEMPIERE-6570.sql`
- language: plpgsql · fidelity: statements · statements recovered: 3
- returns: `TRIGGER`
- also defined in `db/postgresql/functions/delete_ad_attachment_binary.sql` (plpgsql)
- also defined in `migration/iD13/postgresql/202512252116_IDEMPIERE-6640.sql` (plpgsql)

## Statements

| line | statement | condition |
|---|---|---|
| 11 | `if` | `OLD.binarydata IS NOT NULL AND OLD.binarydata <> 0` |
| 12 | · `perform` |  |
| 14 | `return` |  |

