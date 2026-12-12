---
title: "adempiere.bpartnerremitlocation()"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.e5c776
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.bpartnerremitlocation()

A plpgsql function of the source database: it reads 1 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/bpartnerremitlocation(p_c_bpartner_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 4
- arguments: `p_c_bpartner_id numeric`
- returns: `numeric`

**Reads:** [C_BPARTNER_LOCATION](../../source/data-model/c/c_bpartner_location.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 12 | `loop` |  | c_bpartner_location |
| 18 | · `if` | `(v_C_Location_ID IS NULL)` |  |
| 19 | · · `assign` |  |  |
| 22 | `return` |  |  |

