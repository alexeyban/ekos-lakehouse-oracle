---
title: "adempiere.firstof()"
order: 28
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.a393b0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# adempiere.firstof()

- defined in: `postgres://idempiere-db/adempiere/function/firstof(timestamp with time zone, character varying)`
- language: plpgsql · fidelity: statements · statements recovered: 22 · unrecovered: 0
- arguments: `timestamp with time zone, character varying`
- returns: `date`

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 11 | `assign` |  |  |  |
| 12 | `assign` |  |  |  |
| 13 | `if` | `$2 IN ('') / $2 IN ('') / $2 IN ('') / $2 IN ('IYYY','IY','I') / $2 IN ('SYYYY','YYYY','YEAR','SYEAR','YYY','YY','Y') / $2 IN ('Q') / $2 IN ('MONTH','MON','MM','RM') / $2 IN ('IW') / $2 IN ('W') / $2 IN ('DDD','DD','J') / $2 IN ('DAY','DY','D') / $2 IN ('HH','HH12','HH24') / $2 IN ('MI') / $2 IN ('') / $2 IN ('') / $2 IN ('')` |  |  |
| 14 | · `assign` |  |  |  |
| 16 | · `assign` |  |  |  |
| 18 | · `assign` |  |  |  |
| 20 | · `assign` |  |  |  |
| 22 | · `assign` |  |  |  |
| 24 | · `assign` |  |  |  |
| 26 | · `assign` |  |  |  |
| 28 | · `assign` |  |  |  |
| 30 | · `assign` |  |  |  |
| 32 | · `assign` |  |  |  |
| 34 | · `assign` |  |  |  |
| 36 | · `assign` |  |  |  |
| 38 | · `assign` |  |  |  |
| 40 | · `assign` |  |  |  |
| 42 | · `assign` |  |  |  |
| 44 | · `assign` |  |  |  |
| 46 | · `assign` |  |  |  |
| 48 | `assign` |  |  |  |
| 49 | `return` |  |  |  |

