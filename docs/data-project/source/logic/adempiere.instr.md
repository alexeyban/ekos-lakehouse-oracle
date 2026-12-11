---
title: "adempiere.instr()"
order: 34
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.c587c8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# adempiere.instr()

- defined in: `postgres://idempiere-db/adempiere/function/instr(string character varying, string_to_search character varying, beg_index integer, occur_index integer)`
- language: plpgsql · fidelity: statements · statements recovered: 24 · unrecovered: 0
- arguments: `string character varying, string_to_search character varying, beg_index integer, occur_index integer`
- returns: `integer`
- also defined in `postgres://idempiere-db/adempiere/function/instr(character varying, character varying)` (postgres)
- also defined in `postgres://idempiere-db/adempiere/function/instr(string character varying, string_to_search character varying, beg_index integer)` (postgres)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 15 | `if` | `beg_index > 0` |  |  |
| 16 | · `assign` |  |  |  |
| 17 | · `assign` |  |  |  |
| 19 | · `loop` |  |  |  |
| 20 | · · `assign` |  |  |  |
| 22 | · · `if` | `i = 1` |  |  |
| 23 | · · · `assign` |  |  |  |
| 25 | · · · `assign` |  |  |  |
| 28 | · · `assign` |  |  |  |
| 31 | · `if` | `pos = 0` |  |  |
| 32 | · · `return` |  |  |  |
| 34 | · · `return` |  |  |  |
| 37 | · `assign` |  |  |  |
| 38 | · `assign` |  |  |  |
| 39 | · `assign` |  |  |  |
| 41 | · `loop` |  |  |  |
| 42 | · · `assign` |  |  |  |
| 43 | · · `assign` |  |  |  |
| 45 | · · `if` | `pos > 0` |  |  |
| 46 | · · · `assign` |  |  |  |
| 48 | · · · `if` | `occur_number = occur_index` |  |  |
| 49 | · · · · `return` |  |  |  |
| 53 | · · `assign` |  |  |  |
| 56 | · `return` |  |  |  |

