---
title: "delete_ad_image_binary()"
order: 110
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.1ef9fd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# delete_ad_image_binary()

- defined in: `db/postgresql/functions/delete_ad_image_binary.sql`
- language: plpgsql · fidelity: statements · statements recovered: 3 · unrecovered: 0
- returns: `TRIGGER`
- also defined in `migration/iD12/postgresql/202507100820_IDEMPIERE-6617.sql` (plpgsql)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 4 | `if` | `OLD.binarydata IS NOT NULL AND OLD.binarydata <> 0` |  |  |
| 5 | · `perform` |  |  |  |
| 7 | `return` |  |  |  |

