---
title: "isintersectcsv()"
order: 127
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.bfc9fa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# isintersectcsv()

- defined in: `migration/i8.2z/postgresql/202105091048_IDEMPIERE-4771.sql`
- language: plpgsql · fidelity: statements · statements recovered: 3 · unrecovered: 0
- arguments: `p_csv1 character varying, p_csv2 character varying`
- returns: `char`
- also defined in `migration/i8.2z/oracle/202105091048_IDEMPIERE-4771.sql` (plsql)
- also defined in `db/postgresql/functions/isIntersectCSV.sql` (plpgsql)
- also defined in `db/oracle/functions/isIntersectCSV.sql` (plsql)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 200 | `if` | `string_to_array(p_csv1, ',') && string_to_array(p_csv2, ',')` |  |  |
| 202 | · `return` |  |  |  |
| 204 | · `return` |  |  |  |

