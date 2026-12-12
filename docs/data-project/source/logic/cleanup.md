---
title: "Cleanup()"
order: 94
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.266ed8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Cleanup()

A plsql function of the source database: it writes 2 table(s). Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/oracle/procedures/Cleanup.sql`
- language: plsql · fidelity: statements · statements recovered: 4

**Writes:** [AD_FIND](../../source/data-model/ad/ad_find.md), [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md)

## Statements

| line | statement | writes |
|---|---|---|
| 13 | `sql` | ad_pinstance |
| 15 | `sql` | ad_find |
| 17 | `sql` |  |
| 19 | `sql` |  |

