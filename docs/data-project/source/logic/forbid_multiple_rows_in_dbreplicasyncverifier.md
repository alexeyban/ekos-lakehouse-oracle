---
title: "forbid_multiple_rows_in_dbreplicasyncverifier()"
order: 114
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.9acf18
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# forbid_multiple_rows_in_dbreplicasyncverifier()

- defined in: `migration/iD11/postgresql/202406072107_IDEMPIERE-6166.sql`
- language: plpgsql · fidelity: statements · statements recovered: 3 · unrecovered: 0
- returns: `TRIGGER`
- also defined in `db/postgresql/functions/dbreplicasyncverifier.sql` (plpgsql)

**Reads:** [DBREPLICASYNCVERIFIER](../../source/data-model/other/dbreplicasyncverifier.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 17 | `if` | `(SELECT COUNT(*) FROM dbreplicasyncverifier) > 0` | dbreplicasyncverifier |  |
| 18 | · `raise` |  |  |  |
| 20 | `return` |  |  |  |

