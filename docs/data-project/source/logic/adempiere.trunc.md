---
title: "adempiere.trunc()"
order: 61
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.3cf439
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.trunc()

A plpgsql function of the source database: it touches no table, returns `timestamp without time zone`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/trunc(datetime timestamp without time zone)`
- language: plpgsql · fidelity: statements · statements recovered: 1
- arguments: `datetime timestamp without time zone`
- returns: `timestamp without time zone`
- also defined in `postgres://idempiere-db/adempiere/function/trunc(datetime timestamp with time zone)` (postgres)
- also defined in `postgres://idempiere-db/adempiere/function/trunc(datetime timestamp without time zone, format character varying)` (postgres)
- also defined in `postgres://idempiere-db/adempiere/function/trunc(datetime timestamp with time zone, format character varying)` (postgres)
- also defined in `postgres://idempiere-db/adempiere/function/trunc(i interval)` (postgres)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 7 | `return` |  |  |  |

