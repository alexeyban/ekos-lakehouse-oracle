---
title: "adempiere.role_access_update()"
order: 57
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.b31198
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# adempiere.role_access_update()

- defined in: `postgres://idempiere-db/adempiere/function/role_access_update()`
- language: plpgsql · fidelity: statements · statements recovered: 28 · unrecovered: 0
- returns: `void`

**Reads:** [AD_ROLE](../../source/data-model/ad/ad_role.md)

**Writes:** [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md), [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md), [AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md), [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md), [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md), [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 11 | `loop` |  | ad_role |  |
| 16 | · `if` | `r.userlevel = 'S  ' / r.userlevel = ' C ' / r.userlevel = ' CO'` |  |  |
| 18 | · · `assign` |  |  |  |
| 19 | · · `assign` |  |  |  |
| 22 | · · `assign` |  |  |  |
| 23 | · · `assign` |  |  |  |
| 26 | · · `assign` |  |  |  |
| 27 | · · `assign` |  |  |  |
| 29 | · · `assign` |  |  |  |
| 30 | · · `assign` |  |  |  |
| 34 | · `assign` |  |  |  |
| 42 | · `dynamic_execute` |  |  |  |
| 44 | · `assign` |  |  |  |
| 52 | · `dynamic_execute` |  |  |  |
| 54 | · `assign` |  |  |  |
| 62 | · `dynamic_execute` |  |  |  |
| 64 | · `assign` |  |  |  |
| 72 | · `dynamic_execute` |  |  |  |
| 74 | · `assign` |  |  |  |
| 84 | · `dynamic_execute` |  |  |  |
| 86 | · `assign` |  |  |  |
| 95 | · `dynamic_execute` |  |  |  |
| 97 | · `sql` |  |  | ad_window_access |
| 98 | · `sql` |  |  | ad_process_access |
| 99 | · `sql` |  |  | ad_form_access |
| 100 | · `sql` |  |  | ad_workflow_access |
| 101 | · `sql` |  |  | ad_document_action_access |
| 102 | · `sql` |  |  | ad_infowindow_access |

