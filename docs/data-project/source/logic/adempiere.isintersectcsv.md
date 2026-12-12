---
title: "adempiere.isintersectcsv()"
order: 41
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.b8ad3b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.isintersectcsv()

A plpgsql function of the source database: it touches no table, returns `character`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/isintersectcsv(p_csv1 character varying, p_csv2 character varying)`
- language: plpgsql · fidelity: statements · statements recovered: 3
- arguments: `p_csv1 character varying, p_csv2 character varying`
- returns: `character`

## Statements

| line | statement | condition |
|---|---|---|
| 7 | `if` | `string_to_array(p_csv1, ',') && string_to_array(p_csv2, ',')` |
| 9 | · `return` |  |
| 11 | · `return` |  |

