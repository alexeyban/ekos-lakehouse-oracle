---
title: "role_access_update()"
order: 147
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.4863b1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# role_access_update()

A plpgsql function of the source database: it reads 1 table(s) and writes 6, returns `void`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration/processes_post_migration/postgresql/04_role_access_update.sql`
- language: plpgsql · fidelity: statements · statements recovered: 28
- returns: `void`

**Reads:** [AD_ROLE](../../source/data-model/ad/ad_role.md)

**Writes:** [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md), [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md), [AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md), [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md), [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md), [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md)

## Statements

| line | statement | writes |
|---|---|---|
| 8 | `loop` |  |
| 13 | · `if` |  |
| 15 | · · `assign` |  |
| 16 | · · `assign` |  |
| 19 | · · `assign` |  |
| 20 | · · `assign` |  |
| 23 | · · `assign` |  |
| 24 | · · `assign` |  |
| 26 | · · `assign` |  |
| 27 | · · `assign` |  |
| 31 | · `assign` |  |
| 39 | · `dynamic_execute` |  |
| 41 | · `assign` |  |
| 49 | · `dynamic_execute` |  |
| 51 | · `assign` |  |
| 59 | · `dynamic_execute` |  |
| 61 | · `assign` |  |
| 69 | · `dynamic_execute` |  |
| 71 | · `assign` |  |
| 81 | · `dynamic_execute` |  |
| 83 | · `assign` |  |
| 92 | · `dynamic_execute` |  |
| 94 | · `sql` | ad_window_access |
| 95 | · `sql` | ad_process_access |
| 96 | · `sql` | ad_form_access |
| 97 | · `sql` | ad_workflow_access |
| 98 | · `sql` | ad_document_action_access |
| 99 | · `sql` | ad_infowindow_access |

condition is given for 1 of 28 rows only: 13 (`r.userlevel = 'S  ' / r.userlevel = ' C ' / r.userlevel = ' CO'`).

reads is given for 1 of 28 rows only: 8 (ad_role).

