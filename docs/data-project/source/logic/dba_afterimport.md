---
title: "DBA_AfterImport()"
order: 103
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.ee3ac3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# DBA_AfterImport()

A plsql function of the source database: it reads 1 table(s) and writes none. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/oracle/procedures/DBA_AfterImport.sql`
- language: plsql · fidelity: statements · statements recovered: 6

**Reads:** `USER_TABLES`

## Statements

| line | statement |
|---|---|
| 33 | `perform` |
| 36 | `loop` |
| 37 | · `assign` |
| 39 | · `assign` |
| 40 | · `dynamic_execute` |
| 42 | `perform` |

