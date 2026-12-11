---
title: "Cleanup()"
order: 94
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.f42484
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Cleanup()

- defined in: `db/oracle/procedures/Cleanup.sql`
- language: plsql · fidelity: statements · statements recovered: 4 · unrecovered: 0

**Writes:** [AD_FIND](../../source/data-model/ad/ad_find.md), [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 13 | `sql` |  |  | ad_pinstance |
| 15 | `sql` |  |  | ad_find |
| 17 | `sql` |  |  |  |
| 19 | `sql` |  |  |  |

